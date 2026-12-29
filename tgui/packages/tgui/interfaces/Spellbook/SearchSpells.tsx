import { useAtom } from 'jotai';
import { matchesName } from 'tgui/pinyin'; // 自定义修改：共用法术和分类名称的拼音匹配（BUBBER EDIT）
import { Box, NoticeBox, Stack } from 'tgui-core/components';
import { useBackend } from '../../backend';
import { spellSearchAtom } from '.'; import { spellbookDisplay } from '../../localization/spellbookDisplay';
import { SpellTabDisplay } from './SpellTabDisplay';
import type { SpellbookData, SpellEntry } from './types';

export function SearchSpells(props) {
  const { data } = useBackend<SpellbookData>();
  const [spellSearch] = useAtom(spellSearchAtom);
  const { entries } = data;

  const searchStatement = spellSearch.toLowerCase();

  let filteredEntries: SpellEntry[] = [];

  if (searchStatement === 'robeless' || searchStatement === '免法袍') {
    // Lets you just search for robeless spells, you're welcome mindswap-bros
    filteredEntries = entries.filter((entry) => !entry.requires_wizard_garb);
  } else {
    filteredEntries = entries.filter(
      (entry) =>
        matchesName(entry.name, searchStatement) || // 自定义修改：法术名可用拼音，说明保留原文查找（BUBBER EDIT）
        // Unsure about including description. Wizard spell descriptions
        // are painfully original and use the same verbiage often,
        // which may both be a benefit and a curse
        entry.desc
          .toLowerCase()
          .includes(searchStatement) ||
        // Also opting to include category
        // so you can search "rituals" to see them all at once
        matchesName(spellbookDisplay(entry.cat), searchStatement), // 自定义修改：对法术分类的中文显示名搜索拼音（BUBBER EDIT）
    );
  }

  if (filteredEntries.length === 0) {
    return (
      <Stack width="100%" vertical>
        <Stack.Item>
          <NoticeBox>未找到法术！</NoticeBox>
        </Stack.Item>
        <Stack.Item>
          <Box italic align="center" color="lightgrey">
            搜索提示：搜索“免法袍”或“Robeless”
            将只显示无需巫师服饰的法术！
          </Box>
        </Stack.Item>
      </Stack>
    );
  }
  return (
    <SpellTabDisplay
      tabSpells={filteredEntries}
      cooldownOffset={32}
      pointOffset={84}
    />
  );
}
