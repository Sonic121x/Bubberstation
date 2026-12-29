import { useLayoutEffect, useMemo } from 'react';
import { useFuzzySearch } from 'tgui-core/fuzzysearch';
import { matchesName, matchesPinyin } from './index';

type Options<T> = Parameters<typeof useFuzzySearch<T>>[0] & {
  getNames?: (item: T) => string | string[];
  namesEnabled?: boolean;
};

export function useFuzzyNameSearch<T>(options: Options<T>) {
  const {
    searchArray,
    getNames = options.getSearchString,
    namesEnabled = true,
  } = options;
  const { query, results, setQuery } = useFuzzySearch(options);

  useLayoutEffect(() => {
    if (query.trim()) setQuery(query);
  }, [searchArray, namesEnabled]); // 自定义修改：目录更新或切换仅路径模式时刷新原模糊搜索结果 BUBBER EDIT

  const merged = useMemo(() => {
    if (!namesEnabled || !query.trim()) return results;
    const seen = new Set(results);
    const extra = searchArray.filter((item) => {
      if (seen.has(item)) return false;
      const names = getNames(item);
      return Array.isArray(names)
        ? names.some((label) => matchesName(label, query))
        : matchesName(names, query);
    });
    return results.concat(extra);
  }, [query, results, searchArray, getNames, namesEnabled]);

  return { query, results: merged, setQuery };
}

/** Keep literal prefix navigation first, then select the first visible pinyin hit. */
export function useHandbookSearch<T extends { name: string }>(entries: T[]) {
  const { query, setQuery, results } = useFuzzyNameSearch({
    searchArray: entries,
    matchStrategy: 'smart',
    getSearchString: (item) => item.name,
  });
  const visible = [...(query ? results : entries)].sort((a, b) =>
    a.name > b.name ? 1 : -1,
  );
  const findEntry = (keyword: string) =>
    entries.find((item) =>
      item.name.toLowerCase().startsWith(keyword.toLowerCase()),
    ) ?? visible.find((item) => matchesPinyin(item.name, keyword));
  return { query, setQuery, visible, findEntry };
}
