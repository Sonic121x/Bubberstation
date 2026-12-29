#define PINYIN_LIBRARY_BATCH_SIZE 256
#define PINYIN_LIBRARY_CACHE_LIFETIME (30 SECONDS)

/obj/machinery/computer/libraryconsole
	var/tmp/pinyin_updating = FALSE
	var/tmp/pinyin_update_pending = FALSE
	var/tmp/pinyin_cache_key
	var/tmp/pinyin_cache_until = 0
	var/tmp/list/pinyin_book_ids
	// 自定义修改：每台终端只保留最近一次拼音检索的有序书号，翻页时重新核实可见性。

/obj/machinery/computer/libraryconsole/proc/update_db_info()
	if(pinyin_updating)
		pinyin_update_pending = TRUE
		return

	pinyin_updating = TRUE
	do
		pinyin_update_pending = FALSE
		var/list/author_query = z121_pinyin_query(author)
		var/list/title_query = z121_pinyin_query(title)
		if(!author_query && !title_query)
			if(!isnull(pinyin_book_ids))
				pinyin_book_ids = null
				last_search_hash = ""
			update_plain_db_info()
		else
			sending_request = TRUE
			update_pinyin_page(author_query, title_query)
			sending_request = FALSE
			if(!QDELETED(src) && !pinyin_update_pending)
				SStgui.update_uis(src)
	while(pinyin_update_pending && !QDELETED(src))
	pinyin_updating = FALSE
	// 自定义修改：串行处理同一终端的异步查询，管理员连续修改条件时只补查最新请求。

/obj/machinery/computer/libraryconsole/proc/pinyin_library_filters()
	return list("version" = GLOB.library_table_modified, "book_id" = book_id, "category" = category, "author" = author, "title" = title)
	// 自定义修改：缓存按完整筛选条件和本服书库版本区分，不包含页码。

/obj/machinery/computer/libraryconsole/admin_only_do_not_map_in_you_fucker/pinyin_library_filters()
	. = ..()
	.["ckey"] = ckey
	.["show_deleted"] = show_deleted
	// 自定义修改：仅管理员终端可按账号和已删除状态筛选。

/obj/machinery/computer/libraryconsole/proc/update_pinyin_page(list/author_query, list/title_query)
	var/list/filters = pinyin_library_filters()
	var/cache_key = json_encode(filters)
	var/reuse_ids = !isnull(pinyin_book_ids) && pinyin_cache_key == cache_key && world.time < pinyin_cache_until && last_search_hash
	// 自定义修改：同页再次检索也复核当前页可见性，避免显示其他服务器刚隐藏的书目

	params_changed = FALSE
	can_connect = SSdbcore.Connect()
	if(can_connect)
		for(var/attempt in 1 to 2)
			var/list/ids = reuse_ids ? pinyin_book_ids : read_pinyin_books(filters, author_query, title_query)
			if(isnull(ids))
				break
			var/last_page = round(max(length(ids) - 1, 0) / BOOKS_PER_PAGE)
			var/page = clamp(search_page, 0, last_page)
			var/start = page * BOOKS_PER_PAGE + 1
			var/list/page_ids = ids.Copy(start, min(start + BOOKS_PER_PAGE, length(ids) + 1))
			var/list/rows = read_pinyin_books(filters, author_query, title_query, page_ids)
			if(isnull(rows))
				break
			if(length(rows) != length(page_ids))
				reuse_ids = FALSE
				continue
			if(!reuse_ids)
				pinyin_book_ids = ids
				pinyin_cache_key = cache_key
				pinyin_cache_until = world.time + PINYIN_LIBRARY_CACHE_LIFETIME
			page_count = last_page
			search_page = page
			page_content = rows
			last_search_hash = hash_search_info()
			return
	// 自定义修改：共库变更可能让旧页缺书，重建一次命中列表，缓存到期或手动刷新也重新查询。

	last_search_hash = ""
	page_count = 0
	search_page = 0
	page_content = list()
	params_changed = TRUE
	if(filters["version"] != GLOB.library_table_modified)
		pinyin_update_pending = TRUE
	// 自定义修改：查询失败或中途更改条件时不发布旧页面，允许重试。

/obj/machinery/computer/libraryconsole/proc/read_pinyin_books(list/filters, list/author_query, list/title_query, list/page_ids)
	var/list/result = list()
	var/fetch_page = !isnull(page_ids)
	if(fetch_page && !length(page_ids))
		return result

	var/list/arguments = filters.Copy()
	var/admin = ("ckey" in filters)
	var/list/conditions = list("(:category = 'Any' OR category = :category)")
	if(!admin || !filters["show_deleted"])
		conditions += "deleted IS NULL"
	if(admin)
		conditions += "ckey LIKE CONCAT('%', :ckey, '%')"
	if(filters["book_id"])
		conditions += "id LIKE CONCAT('%', :book_id, '%')"
	var/author_like = "author LIKE CONCAT('%', :author, '%')"
	var/title_like = "title LIKE CONCAT('%', :title, '%')"
	conditions += author_query ? "([author_like] OR LENGTH(author) != CHAR_LENGTH(author) OR LOCATE('&#', author))" : author_like
	conditions += title_query ? "([title_like] OR LENGTH(title) != CHAR_LENGTH(title) OR LOCATE('&#', title))" : title_like
	// 自定义修改：数据库先限制可见范围并保留原有 LIKE 语义，只有含非 ASCII 字符或数字实体的名称还需拼音判断。

	var/fields = "id, author, title, [author_like], [title_like]"
	if(fetch_page)
		fields += admin ? ", category, ckey, deleted" : ", category"
		var/list/placeholders = list()
		for(var/index in 1 to length(page_ids))
			placeholders += ":id[index]"
			arguments["id[index]"] = page_ids[index]
		conditions += "id IN ([placeholders.Join(",")])"
	// 自定义修改：出页一次查询整页书号，普通终端不读取管理员字段。

	var/base_query = "SELECT [fields] FROM [format_table_name("library")] WHERE [conditions.Join(" AND ")]"
	var/batch_size
	do
		var/before = isnull(arguments["before_id"]) ? "" : "AND id < :before_id"
		var/datum/db_query/batch = SSdbcore.NewQuery("[base_query] [before] ORDER BY id DESC LIMIT [PINYIN_LIBRARY_BATCH_SIZE]", arguments)
		if(!batch)
			return null
		if(!batch.Execute())
			qdel(batch)
			return null
		batch_size = 0
		while(batch.NextRow())
			CHECK_TICK
			var/list/row = batch.item
			arguments["before_id"] = row[1]
			batch_size++
			var/book_author = html_decode(row[2])
			var/book_title = html_decode(row[3])
			if(!text2num(row[4]) && !z121_pinyin_find(book_author, author_query))
				continue
			if(!text2num(row[5]) && !z121_pinyin_find(book_title, title_query))
				continue
			if(!fetch_page)
				result += row[1]
				continue
			var/list/book = list("id" = row[1], "author" = book_author, "title" = book_title, "category" = row[6])
			if(admin)
				book["author_ckey"] = row[7]
				book["deleted"] = row[8]
			result += list(book)
		qdel(batch)
		if(QDELETED(src) || json_encode(filters) != json_encode(pinyin_library_filters()))
			return null
	while(!fetch_page && batch_size == PINYIN_LIBRARY_BATCH_SIZE)
	return result
	// 自定义修改：按书号倒序分批检查独立的作者与书名，丢弃过时结果，所有命中统一计数和分页。

#undef PINYIN_LIBRARY_CACHE_LIFETIME
#undef PINYIN_LIBRARY_BATCH_SIZE
