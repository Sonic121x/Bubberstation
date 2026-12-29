// Based on Ratwood-2.0-KUKUtrans 4df700fde4, modular_z121/pinyin/search.dm.
// TGUI and server-side name filters read the same two UTF-8 resources.
/datum/z121_pinyin
	var/list/readings = list()
	var/list/phrases = list()
	var/list/recent = list()
	var/list/previous = list()

/datum/z121_pinyin/New()
	..()
	var/list/groups = json_decode(file2text('modular_z121/pinyin/readings.json'))
	for(var/group in groups)
		var/list/options = splittext(group, " ")
		for(var/sound in options.Copy())
			options |= copytext(sound, 1, 2)
		for(var/character in splittext_char(groups[group], ""))
			readings[character] = options

	var/list/words = json_decode(file2text('modular_z121/pinyin/phrases.json'))
	for(var/word in words)
		var/first = copytext_char(word, 1, 2)
		if(!phrases[first])
			phrases[first] = list()
		var/list/candidates = phrases[first]
		var/list/sequence = list()
		for(var/sound in splittext(words[word], " "))
			sequence += list(list(sound, copytext(sound, 1, 2)))
		candidates[word] = sequence
	// 自定义修改：按读音共用字表选项，按词首索引多音词，避免重复分配读音列表

/// Cache two generations of names. Dynamic titles must not accumulate across a round.
/datum/z121_pinyin/proc/index_name(label)
	if(recent[label])
		return recent[label]
	if(length(recent) >= 2048)
		previous = recent
		recent = list()
	if(previous[label])
		recent[label] = previous[label]
		return recent[label]

	var/normalized = lowertext(label)
	var/size = length_char(normalized)
	var/list/tokens = list()
	var/initials = ""
	var/offset = 1
	var/has_reading = FALSE
	var/i = 1
	while(i <= size)
		var/first = copytext_char(normalized, i, i + 1)
		var/list/sequence = null
		var/list/candidates = phrases[first]
		for(var/word in candidates)
			var/list/sounds = candidates[word]
			if(length(sounds) > length(sequence) && copytext_char(normalized, i, i + length(sounds)) == word)
				sequence = sounds
		var/span = sequence ? length(sequence) : 1
		for(var/j in 1 to span)
			var/character = copytext_char(normalized, i, i + 1)
			i++
			if(character != " ")
				var/list/options = sequence ? sequence[j] : readings[character]
				var/starts = character
				if(options)
					has_reading = TRUE
					for(var/sound in options)
						if(length(sound) == 1)
							starts += sound
				initials += starts
				tokens += list(list(character, options, starts, offset))
			offset += length(character)
	var/list/indexed = list(has_reading ? initials : "", tokens)
	recent[label] = indexed
	return indexed
	// 自定义修改：缓存有限数量的画作与书目名称，优先采用最长词组的读音

/// Return a byte offset like findtext(). Merge alternative readings at each character.
/datum/z121_pinyin/proc/find_match(label, list/needle)
	if(length_char(label) == length(label))
		return 0
	var/list/indexed = index_name(label)
	var/first = needle["first"]
	if(!findtextEx(indexed[1], first))
		return 0
	var/list/tokens = indexed[2]
	var/query = needle["text"]
	var/size = length(query)
	for(var/start in 1 to length(tokens))
		var/list/first_token = tokens[start]
		if(!findtextEx(first_token[3], first))
			continue
		if(size == 1)
			return first_token[4]
		var/list/active = list(1)
		for(var/i in start to length(tokens))
			var/list/token = tokens[i]
			var/list/options = token[2]
			var/list/following = list()
			for(var/pos in active)
				for(var/k in 0 to length(options))
					var/part = k ? options[k] : token[1]
					var/end = pos + length(part)
					if(end > size)
						if(findtextEx(part, copytext(query, pos)) == 1)
							return first_token[4]
					else if(findtextEx(query, part, pos) == pos)
						following |= end
			if(!length(following))
				break
			active = following
	return 0
	// 自定义修改：支持连续的汉字、全拼、首字母和末音节前缀，比较时不截断多字节字符

/// Prepare the query once per list, only when pinyin can add results.
/proc/z121_pinyin_query(query)
	var/static/regex/letters = regex(@"[a-zA-ZüÜ]")
	if(!istext(query) || !length(query) || !letters.Find(query))
		return null
	var/static/datum/z121_pinyin/dictionary
	if(!dictionary)
		dictionary = new
	var/normalized = replacetext(replacetext(lowertext(query), "ü", "v"), " ", "")
	return list("text" = normalized, "first" = copytext_char(normalized, 1, 2), "dictionary" = dictionary)
	// 自定义修改：按需加载离线词库，统一处理字母大小写、空格与 ü

/proc/z121_pinyin_find(label, list/needle)
	if(!needle || !istext(label))
		return 0
	var/datum/z121_pinyin/dictionary = needle["dictionary"]
	return dictionary.find_match(label, needle)
	// 自定义修改：为原文检索补充显示名称拼音匹配，未命中时返回零
