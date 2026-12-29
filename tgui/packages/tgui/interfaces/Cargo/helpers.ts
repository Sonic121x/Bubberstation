import { filter } from 'es-toolkit/compat';
import { matchesName } from 'tgui/pinyin'; // 自定义修改：货运按补给包名称匹配拼音（BUBBER EDIT）
import { flow } from 'tgui-core/fp';

import type { Supply, SupplyCategory } from './types';
export { cargoCategoryDisplay, cargoSubcategoryDisplay } from './cargoDisplay'; // BUBBER EDIT
/**
 * Take entire supplies tree
 * and return a flat supply pack list that matches search,
 * sorted by name and only the first page.
 * @param {Supply[]} supplies Supplies list, aka Object.values(data.supplies)
 * @param {string} search The search term
 * @returns {Supply[]} The flat list of supply packs.
 */
export function searchForSupplies(
  supplies: SupplyCategory[],
  search: string,
): Supply[] {
  const lowerSearch = search.toLowerCase();

  return flow([
    // Flat categories
    (initialSupplies: SupplyCategory[]) =>
      initialSupplies.flatMap((category) => category.packs),
    // Filter by name or desc
    (flatMapped: Supply[]) =>
      filter(
        flatMapped,
        (pack: Supply) =>
          matchesName(pack.name, lowerSearch) || // 自定义修改：仅名称支持拼音，说明仍按原文查找（BUBBER EDIT）
          pack.desc?.toLowerCase().includes(lowerSearch),
      ),
    // Just the first page
    (filtered: Supply[]) => filtered.slice(0, 25),
  ])(supplies);
}
