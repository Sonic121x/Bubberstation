import { Box } from 'tgui-core/components';
import { createNameSearch as createSearch } from 'tgui/pinyin'; // 自定义修改：分组拾取列表按物品名称匹配拼音（BUBBER EDIT）

import { LootBox } from './LootBox';
import type { SearchGroup, SearchItem } from './types';

type Props = {
  contents: Record<string, SearchItem[]>;
  searchText: string;
};

export function GroupedContents(props: Props) {
  const { contents, searchText } = props;

  const filteredContents: SearchGroup[] = Object.entries(contents)
    .filter(createSearch(searchText, ([_, items]) => items[0].name))
    .map(([_, items]) => ({ amount: items.length, item: items[0] }));

  return (
    <Box m={-0.5}>
      {filteredContents.map((group) => (
        <LootBox key={group.item.name} group={group} />
      ))}
    </Box>
  );
}
