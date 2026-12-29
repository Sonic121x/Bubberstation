import { useState } from 'react';
import { Box, Button, Icon, Input, Section, Table } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { createNameSearch as createSearch } from 'tgui/pinyin'; // 自定义修改：船员监控按姓名匹配拼音（BUBBER EDIT）

import { useBackend } from '../backend';
import { COLORS } from '../constants';
import { Window } from '../layouts';
import { areaDisplay, recordDisplay, type BatchDisplayData } from '../localization/batchThreeDisplay';
const HEALTH_COLOR_BY_LEVEL = [
  '#17d568',
  '#c4cf2d',
  '#e67e22',
  '#ed5100',
  '#e74c3c',
  '#801308',
];

const STAT_LIVING = 0;
const STAT_DEAD = 4;

const jobIsHead = (jobId: number) => jobId % 10 === 0;

const SORT_OPTIONS = [
  {
    name: '职务',
    sort: (a: CrewSensor, b: CrewSensor) => {
      return a.ijob - b.ijob;
    }
  },
  {
    name: '姓名',
    sort: (a: CrewSensor, b: CrewSensor) => {
      if (a.name > b.name) return 1;
      if (a.name < b.name) return -1;
      return 0;
    }
  },
  {
    name: '区域',
    sort: (a: CrewSensor, b: CrewSensor) => {
      if (a.area === undefined) return 1;
      if (b.area === undefined) return -1;
      if (a.area > b.area) return 1;
      if (a.area < b.area) return -1;
      return 0;
    }
  },
  {
    name: '生命体征',
    sort: (a: CrewSensor, b: CrewSensor) => {
      if (a.life_status > b.life_status) return -1;
      if (a.life_status < b.life_status) return 1;

      if (b.oxydam === undefined) return -1;
      if (a.oxydam === undefined) return 1;

      if (a.health < b.health) return -1;
      if (a.health > b.health) return 1;

      return 0;
    }
  }
];

const jobToColor = (jobId: number) => {
  if (jobId === 0) {
    return COLORS.department.captain;
  }
  if (jobId >= 10 && jobId < 20) {
    return COLORS.department.security;
  }
  if (jobId >= 20 && jobId < 30) {
    return COLORS.department.medbay;
  }
  if (jobId >= 30 && jobId < 40) {
    return COLORS.department.science;
  }
  if (jobId >= 40 && jobId < 50) {
    return COLORS.department.engineering;
  }
  if (jobId >= 50 && jobId < 60) {
    return COLORS.department.cargo;
  }
  if (jobId >= 60 && jobId < 200) {
    return COLORS.department.service;
  }
  if (jobId >= 200 && jobId < 230) {
    return COLORS.department.centcom;
  }
  return COLORS.department.other;
};

const statToIcon = (life_status: number) => {
  switch (life_status) {
    case STAT_LIVING:
      return 'heart';
    case STAT_DEAD:
      return 'skull';
  }
  return 'heartbeat';
};

const healthToAttribute = (
  oxy: number,
  tox: number,
  burn: number,
  brute: number,
  attributeList: string[],
) => {
  const healthSum = oxy + tox + burn + brute;
  const level = Math.min(Math.max(Math.ceil(healthSum / 25), 0), 5);
  return attributeList[level];
};

type HealthStatProps = {
  type: string;
  value: number;
};

const HealthStat = (props: HealthStatProps) => {
  const { type, value } = props;
  return (
    <Box inline width={2} color={COLORS.damageType[type]} textAlign="center">
      {value}
    </Box>
  );
};

export const CrewConsole = () => {
  return (
    <Window title="船员监控" width={600} height={600}>
      <Window.Content scrollable>
        <Section minHeight="540px">
          <CrewTable />
        </Section>
      </Window.Content>
    </Window>
  );
};

type CrewSensor = {
  name: string;
  assignment: string | undefined;
  ijob: number;
  life_status: number;
  oxydam: number;
  toxdam: number;
  burndam: number;
  brutedam: number;
  area: string | undefined;
  health: number;
  ref: string;
};

type CrewConsoleData = BatchDisplayData & {
  sensors: CrewSensor[];
  link_allowed: BooleanLike;
};

const CrewTable = () => {
  const { data } = useBackend<CrewConsoleData>();
  const { sensors } = data;

  const [sortAsc, setSortAsc] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [indexOfSortingOption, setIndexOfSortingOption] = useState(0);

  const cycleSortBy = () => {
    setIndexOfSortingOption((indexOfSortingOption + 1) % SORT_OPTIONS.length);
  };

  const nameSearch = createSearch(
    searchQuery,
    (crew: CrewSensor) => crew.name,
    (crew) => (crew.name === 'Unknown' ? '未知' : crew.name),
  ); // 自定义修改：无身份信息时也可按显示的“未知”及其拼音查找，保留原名搜索（BUBBER EDIT）

  const sorted = sensors.filter(nameSearch).sort((a, b) =>
    sortAsc
      ? SORT_OPTIONS[indexOfSortingOption].sort(a, b)
      : SORT_OPTIONS[indexOfSortingOption].sort(b, a)
  );

  return (
    <Section
      title={
        <>
          <Button onClick={cycleSortBy}>{SORT_OPTIONS[indexOfSortingOption].name}</Button>
          <Button onClick={() => setSortAsc(!sortAsc)}>
            <Icon
              style={{ marginLeft: '2px' }}
              name={sortAsc ? 'chevron-up' : 'chevron-down'}
            />
          </Button>
          <Input
            placeholder="搜索姓名……"
            onChange={setSearchQuery}
            value={searchQuery}
          />
        </>
      }
    >
      <Table>
        <Table.Row>
          <Table.Cell bold>姓名</Table.Cell>
          <Table.Cell bold collapsing />
          <Table.Cell bold collapsing textAlign="center">
            生命体征
          </Table.Cell>
          <Table.Cell bold textAlign="center">
            位置
          </Table.Cell>
          {!!data.link_allowed && (
            <Table.Cell bold collapsing textAlign="center">
              追踪
            </Table.Cell>
          )}
        </Table.Row>
        {sorted.map((sensor) => (
          <CrewTableEntry sensor_data={sensor} key={sensor.ref} />
        ))}
      </Table>
    </Section>
  );
};

type CrewTableEntryProps = {
  sensor_data: CrewSensor;
};

const CrewTableEntry = (props: CrewTableEntryProps) => {
  const { act, data } = useBackend<CrewConsoleData>();
  const { link_allowed } = data;
  const { sensor_data } = props;
  const {
    name,
    assignment,
    ijob,
    life_status,
    oxydam,
    toxdam,
    burndam,
    brutedam,
    area,
    ref,
  } = sensor_data;

  return (
    <Table.Row className="candystripe">
      <Table.Cell bold={jobIsHead(ijob)} color={jobToColor(ijob)}>
        {name === 'Unknown' ? '未知' : name}
        {assignment !== undefined ? ` (${recordDisplay(assignment, data)})` : ''}
      </Table.Cell>
      <Table.Cell collapsing textAlign="center">
        {oxydam !== undefined ? (
          <Icon
            name={statToIcon(life_status)}
            color={healthToAttribute(
              oxydam,
              toxdam,
              burndam,
              brutedam,
              HEALTH_COLOR_BY_LEVEL,
            )}
            size={1}
          />
        ) : life_status !== STAT_DEAD ? (
          <Icon name="heart" color="#17d568" size={1} />
        ) : (
          <Icon name="skull" color="#801308" size={1} />
        )}
      </Table.Cell>
      <Table.Cell collapsing textAlign="center">
        {oxydam !== undefined ? (
          <Box inline>
            <HealthStat type="oxy" value={oxydam} />
            {'/'}
            <HealthStat type="toxin" value={toxdam} />
            {'/'}
            <HealthStat type="burn" value={burndam} />
            {'/'}
            <HealthStat type="brute" value={brutedam} />
          </Box>
        ) : life_status !== STAT_DEAD ? (
          '存活'
        ) : (
          '死亡'
        )}
      </Table.Cell>
      <Table.Cell>
        {area !== '~' && area !== undefined ? (
          areaDisplay(area, data)
        ) : (
          <Icon name="question" color="#ffffff" size={1} />
        )}
      </Table.Cell>
      {!!link_allowed && (
        <Table.Cell collapsing>
          <Button
            onClick={() =>
              act('select_person', {
                ref: ref,
              })
            }
          >
            追踪
          </Button>
        </Table.Cell>
      )}
    </Table.Row>
  );
};
