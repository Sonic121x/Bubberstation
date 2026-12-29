import { useState } from 'react';
import {
  Button,
  DmIcon,
  Flex,
  Icon,
  Input,
  Section,
  Stack,
} from 'tgui-core/components';
import { toTitleCase } from 'tgui-core/string';
import { createNameSearch as createSearch } from 'tgui/pinyin'; // 自定义修改：矿石容器按矿石名称匹配拼音（BUBBER EDIT）

import { useBackend } from '../backend';
import { Window } from '../layouts';

type Ores = {
  id: string;
  name: string;
  amount: number;
  icon: string;
  icon_state: string;
};

type Data = {
  ores: Ores[];
};

export const OreContainer = (props) => {
  const { act, data } = useBackend<Data>();
  const { ores = [] } = data;
  const [searchItem, setSearchItem] = useState('');
  const search = createSearch(searchItem, (ore: Ores) => ore.name);
  const ores_filtered =
    searchItem.length > 0 ? ores.filter((ore) => search(ore)) : ores;

  return (
    <Window title="矿石容器" width={550} height={400}>
      <Window.Content>
        <Stack fill vertical>
          <Stack.Item>
            <Section>
              <Input
                autoFocus
                position="relative"
                mt={0.5}
                bottom="5%"
                height="20px"
                placeholder="搜索矿石……"
                value={searchItem}
                onChange={setSearchItem}
                fluid
              />
            </Section>
          </Stack.Item>
          <Stack.Item grow>
            <Section title="库存" fill scrollable>
              <Stack wrap>
                {ores_filtered.map((ore) => (
                  <Flex.Item key={ore.id}>
                    <Flex direction="column" m={0.5} textAlign="center">
                      <Flex.Item>
                        <DmIcon
                          height="64px"
                          width="64px"
                          icon={ore.icon}
                          icon_state={ore.icon_state}
                          fallback={<Icon name="spinner" size={2} spin />}
                        />
                      </Flex.Item>
                      <Flex.Item>
                        <Orename ore_name={toTitleCase(ore.name)} />
                      </Flex.Item>
                      <Flex.Item>数量：{ore.amount}</Flex.Item>
                      <Flex.Item>
                        <Button
                          content="取出"
                          color="transparent"
                          onClick={() =>
                            act('withdraw', {
                              reference: ore.id,
                            })
                          }
                        />
                      </Flex.Item>
                    </Flex>
                  </Flex.Item>
                ))}
              </Stack>
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const Orename = (props) => {
  const { ore_name } = props;
  const return_name = ore_name.split(' ');
  if (return_name.length === 0) {
    return null;
  }
  return return_name[0];
};
