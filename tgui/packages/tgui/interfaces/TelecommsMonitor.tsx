import { useMemo, useState } from 'react';
import { matchesPinyin } from 'tgui/pinyin'; // 自定义修改：电信监控按预设机器的中文标签匹配拼音（BUBBER EDIT）
import {
  Box,
  Button,
  Input,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { toTitleCase } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { telecommsDisplay } from './common/telecommsDisplay';
enum Screen {
  Main,
  Machine,
}

type Machine = {
  id: string;
  name: string;
  icon: string;
};

type BaseMachine = { network: string; linkedMachines: Machine[] } & Machine;

type Data = {
  screen: Screen;
  statusMessage: string;
  machine?: BaseMachine;
  network: string;
  machines?: Machine[];
};

export const TelecommsMonitor = (props: any) => {
  const { data } = useBackend<Data>();
  const { screen, statusMessage } = data;

  return (
    <Window width={350} height={500} title="电信监控控制台">
      <Window.Content>
        <Stack vertical fill>
          <Stack.Item>
            {!!statusMessage && <NoticeBox>{statusMessage}</NoticeBox>}
          </Stack.Item>
          <Stack.Item grow>
            {(screen === Screen.Main && <MainScreen />) ||
              (screen === Screen.Machine && <MachineScreen />)}
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const MainScreen = (props: any) => {
  const { act, data } = useBackend<Data>();
  const { network, machines = [] } = data;

  const [networkId, setNetworkId] = useState(network);

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Section fill>
          <Stack fill>
            <Stack.Item grow>
              <Input
                fluid
                value={networkId}
                onChange={setNetworkId}
                placeholder="输入网络 ID……"
                onEnter={() => act('probe', { id: networkId })}
              />
            </Stack.Item>
            <Stack.Item>
              <Button onClick={() => act('probe', { id: networkId })}>
                探测网络
              </Button>
            </Stack.Item>
          </Stack>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <MachineList
          title="检测到的网络实体"
          buttons={
            <Button
              icon="trash"
              color="red"
              tooltip="清空缓冲区"
              disabled={machines.length === 0}
              onClick={() => act('flush')}
            />
          }
          machines={machines}
          onSelect={(machine) => act('view', { id: machine.id })}
        />
      </Stack.Item>
    </Stack>
  );
};

const MachineScreen = (props: any) => {
  const { act, data } = useBackend<Data>();
  const { id, name, network, linkedMachines } = data.machine!;

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Section
          title="实体信息"
          buttons={
            <Button icon="home" onClick={() => act('home')}>
              主菜单
            </Button>
          }
        >
          <LabeledList>
            <LabeledList.Item label="网络">{telecommsDisplay(network)}</LabeledList.Item>
            <LabeledList.Item label="网络 ID">{telecommsDisplay(id)}</LabeledList.Item>
            <LabeledList.Item label="网络实体">
              {telecommsDisplay(toTitleCase(name))}
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <MachineList
          title="已连接实体"
          machines={linkedMachines}
          onSelect={(machine) => act('view', { id: machine.id })}
        />
      </Stack.Item>
    </Stack>
  );
};

type MachineListProps = {
  title: string;
  buttons?: React.ReactNode;
  machines: Machine[];
  onSelect: (machine: Machine) => void;
};

const MachineList = (props: MachineListProps) => {
  const { title, buttons, machines, onSelect } = props;

  const [searching, setSearching] = useState(false);
  const [search, setSearch] = useState('');

  const sortedMachines = useMemo(
    () =>
      machines.filter((machine) => {
        const label = telecommsDisplay(machine.id);
        return (
          `${machine.id} ${label}`.toLowerCase().includes(search.toLowerCase()) ||
          (label !== machine.id && matchesPinyin(label, search))
        );
      }),
    [search, machines], // 自定义修改：设备变化时更新筛选，原始 ID 仍按原文搜索（BUBBER EDIT）
  );

  return (
    <Section
      scrollable
      fill
      title={title}
      buttons={
        <>
          <Button
            icon="magnifying-glass"
            selected={searching}
            disabled={machines.length === 0}
            tooltip="按 ID 搜索"
            onClick={() => setSearching(!searching)}
          />
          {buttons}
        </>
      }
    >
      {sortedMachines.length > 0 || searching ? ( // 自定义修改：拼音尚未输入完整时保留搜索框（BUBBER EDIT）
        <Stack fill vertical>
          <Stack.Item grow>
            <Stack fill vertical>
              {sortedMachines.map((machine, index) => (
                <Stack.Item key={index}>
                  <Button
                    fluid
                    verticalAlignContent="middle"
                    tooltip={telecommsDisplay(toTitleCase(machine.name))}
                    onClick={() => onSelect(machine)}
                  >
                    <Stack fill align="center">
                      <Stack.Item>
                        <Box
                          className={classes(['tcomms32x32', machine.icon])}
                        />
                      </Stack.Item>
                      <Stack.Item grow>{telecommsDisplay(machine.id)}</Stack.Item>
                    </Stack>
                  </Button>
                </Stack.Item>
              ))}
            </Stack>
          </Stack.Item>
          {searching && (
            <Stack.Item height={2}>
              <Input
                mx={1}
                fluid
                autoFocus
                value={search}
                verticalAlign="middle"
                placeholder="输入机器 ID……"
                onChange={setSearch}
              />
            </Stack.Item>
          )}
        </Stack>
      ) : (
        <NoticeBox>没有已连接的机器！</NoticeBox>
      )}
    </Section>
  );
};
