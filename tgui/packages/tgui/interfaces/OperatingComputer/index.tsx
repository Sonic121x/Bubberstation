import '../../styles/interfaces/OperatingComputer.scss';

import { useFuzzyNameSearch } from 'tgui/pinyin/useFuzzyNameSearch'; // 自定义修改：为手术目录添加拼音检索 BUBBER EDIT
import { Section, Stack, Tabs } from 'tgui-core/components';
import { useBackend, useSharedState } from '../../backend';
import { Window } from '../../layouts';
import { craftToolDisplay } from '../../localization/zhCraftToolDisplay'; // 自定义修改：采用手术目录实际显示的中文工具名 BUBBER EDIT
import { ExperimentView } from './ExperimentView';
import { PatientStateView } from './PatientStateView';
import { SurgeryProceduresView } from './SurgeryProceduresView';
import {
  ComputerTabs,
  type OperatingComputerData,
  type OperationData,
} from './types';

export const OperatingComputer = () => {
  const [tab, setTab] = useSharedState('tab', 1);
  const { data } = useBackend<OperatingComputerData>();
  const { surgeries, techwebs } = data;

  const { query, setQuery, results } = useFuzzyNameSearch({
    searchArray: surgeries,
    matchStrategy: 'aggressive',
    getSearchString: (item: OperationData) => `${item.name} ${item.tool_rec}`,
    getNames: (item) => [
      item.name,
      ...craftToolDisplay(item.tool_rec).split(' / '),
    ],
  }); // 自定义修改：手术名与各工具显示名独立匹配，保留原有英文模糊检索 BUBBER EDIT

  const [pinnedOperations, setPinnedOperations] = useSharedState<string[]>(
    'pinned_operation',
    [],
  );

  return (
    <Window
      width={tab === ComputerTabs.PatientState ? 350 : 430}
      height={610}
      theme="operating_computer"
    >
      <Window.Content>
        <Stack vertical fill>
          <Stack.Item>
            <Tabs fluid>
              <Tabs.Tab
                selected={tab === ComputerTabs.PatientState}
                onClick={() => setTab(1)}
              >
                患者状态
              </Tabs.Tab>
              <Tabs.Tab
                selected={tab === ComputerTabs.OperationCatalog}
                onClick={() => setTab(2)}
              >
                手术目录
              </Tabs.Tab>
              {!!techwebs.length && (
                <Tabs.Tab
                  selected={tab === ComputerTabs.Experiments}
                  onClick={() => setTab(3)}
                >
                  实验
                </Tabs.Tab>
              )}
            </Tabs>
          </Stack.Item>
          <Stack.Item grow>
            {tab === ComputerTabs.PatientState && (
              <PatientStateView
                setTab={setTab}
                setSearchText={setQuery}
                pinnedOperations={pinnedOperations}
                setPinnedOperations={setPinnedOperations}
              />
            )}
            {tab === ComputerTabs.OperationCatalog && (
              <SurgeryProceduresView
                searchedSurgeries={results}
                searchText={query}
                setSearchText={setQuery}
                pinnedOperations={pinnedOperations}
                setPinnedOperations={setPinnedOperations}
              />
            )}
            {tab === ComputerTabs.Experiments && <ExperimentView />}
          </Stack.Item>
          <Stack.Item textAlign="right" color="label" fontSize="0.7em">
            <Section>
              DefOS 1.0 &copy; 纳米传讯—德福雷斯特公司。保留所有
              权利。
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
