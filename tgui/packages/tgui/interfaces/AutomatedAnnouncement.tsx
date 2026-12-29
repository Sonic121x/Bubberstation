import { sortBy } from 'es-toolkit';
import { filter } from 'es-toolkit/compat';
import { useState } from 'react';
import { matchesName } from 'tgui/pinyin'; // 自定义修改：区分公告名和公告正文的搜索方式（BUBBER EDIT）
import {
  Button,
  Input,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
  Table,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { batchThreeDisplay as chineseDisplay } from '../localization/batchThreeDisplay';
type AASConfigEntry = {
  name: string;
  entryRef: string;
  enabled: BooleanLike;
  modifiable: BooleanLike;
  announcementLinesMap: Record<string, string>;
  generalTooltip: string;
  varsAndTooltipsMap: Record<string, string>;
};

type Data = {
  config_entries: AASConfigEntry[];
  max_announcement_len: number;
};

export const AutomatedAnnouncement = (props) => {
  const { act, data } = useBackend<Data>();
  const { config_entries = [], max_announcement_len } = data;

  const [search, setSearch] = useState('');

  const isEntryMatch = (entry: AASConfigEntry, search: string) => {
    if (!search) return true;
    const { name, announcementLinesMap = [], varsAndTooltipsMap = [] } = entry;
    switch (true) {
      case matchesName(name, search): // 自定义修改：支持按拼音搜索公告名称（BUBBER EDIT）
      case Object.keys(announcementLinesMap).some((lineKey) =>
        matchesName(chineseDisplay(lineKey), search), // 自定义修改：按界面中的中文行名匹配拼音（BUBBER EDIT）
      ):
      case Object.values(announcementLinesMap).some((line) =>
        line.toLowerCase().includes(search?.toLowerCase()),
      ):
      case Object.keys(varsAndTooltipsMap).some((varName) =>
        varName.toLowerCase().includes(search?.toLowerCase()),
      ):
        return true;
      default:
        return false;
    }
  };

  const errorMessage = !config_entries.length
    ? '未检测到可配置选项！请向纳米传讯报告。'
    : '没有匹配项，请调整搜索条件。';

  const sorted = sortBy(
    filter(config_entries, (entry) => isEntryMatch(entry, search)),
    [(entry) => entry.name],
  );
  return (
    <Window title="自动公告系统" width={500} height={280}>
      <Window.Content>
        <Stack fill vertical>
          <Stack.Item>
            <LabeledList>
              <LabeledList.Item label="搜索">
                <Input fluid placeholder="名称/公告/变量" onChange={setSearch} />
              </LabeledList.Item>
            </LabeledList>
          </Stack.Item>
          <Stack.Item grow>
            {!sorted.length ? (
              <NoticeBox>{errorMessage}</NoticeBox>
            ) : (
              <Section fill scrollable>
                {sorted.map((entry, index) => (
                  <Section
                    key={entry.entryRef}
                    title={entry.name}
                    buttons={
                      <>
                        <Button
                          icon="info"
                          tooltip={
                            (entry.generalTooltip
                              ? `${entry.generalTooltip}\n`
                              : '') +
                            Object.entries(entry.varsAndTooltipsMap)
                              .map(
                                ([varName, tooltip]) =>
                                  `%${varName} ${tooltip}`,
                              )
                              .join('\n')
                          }
                          tooltipPosition="left"
                        />
                        <Button
                          icon={entry.enabled ? 'power-off' : 'times'}
                          selected={entry.enabled}
                          disabled={!entry.modifiable}
                          tooltip={
                            !entry.modifiable
                              ? '中央指挥部已禁止编辑！'
                              : undefined
                          }
                          onClick={() =>
                            act('Toggle', { entryRef: entry.entryRef })
                          }
                        >
                          {entry.enabled ? '开启' : '关闭'}
                        </Button>
                      </>
                    }
                  >
                    <Table>
                      {Object.entries(entry.announcementLinesMap).map(
                        ([lineKey, announcementLine]) => (
                          <Table.Row key={lineKey}>
                            <Table.Cell collapsing color="label">
                              {chineseDisplay(lineKey)}：
                            </Table.Cell>
                            <Table.Cell>
                              <Input
                                fluid
                                value={announcementLine}
                                disabled={!entry.modifiable}
                                maxLength={max_announcement_len}
                                onBlur={(value) =>
                                  act('Text', {
                                    entryRef: entry.entryRef,
                                    lineKey,
                                    newText: value,
                                  })
                                }
                              />
                            </Table.Cell>
                          </Table.Row>
                        ),
                      )}
                    </Table>
                  </Section>
                ))}
              </Section>
            )}
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
