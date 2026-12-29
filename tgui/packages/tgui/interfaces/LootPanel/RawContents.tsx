import { Box } from 'tgui-core/components';
import { createNameSearch as createSearch } from 'tgui/pinyin'; // 自定义修改：逐项拾取列表按物品名称匹配拼音（BUBBER EDIT）

import { LootBox } from './LootBox';
import type { SearchItem } from './types';

type Props = {
  contents: SearchItem[];
  searchText: string;
};

export function RawContents(props: Props) {
  const { contents, searchText } = props;

  const filteredContents = contents.filter(
    createSearch(searchText, (item: SearchItem) => item.name),
  );

  return (
    <Box m={-0.5}>
      {filteredContents.map((item) => (
        <LootBox key={item.ref} item={item} />
      ))}
    </Box>
  );
}
