import { BlockQuote, Section, Stack } from 'tgui-core/components';

import { Window } from '../layouts';

const tipstyle = {
  color: 'white',
};

const noticestyle = {
  color: 'lightblue',
};

export const AntagInfoWireCorrupted = (props) => {
  return (
    <Window width={660} height={660}>
      <Window.Content backgroundColor="#0d0d0d">
        <Stack fill>
          <Stack.Item>
            <Section fill>
              <Stack vertical fill>
                <Stack.Item fontSize="25px">
                  你是线缆侵蚀者
                </Stack.Item>
                <Stack.Item>
                  <BlockQuote>
                    你已融入血肉心智。所有隶属于血肉心智的
                    实体、建筑和生物都是你的盟友，
                    不得攻击它们。扮演这个角色时，
                    请时刻牢记你是血肉心智的一员。
                    你的首要目标是转化其他宿主，让血肉不断蔓延。
                  </BlockQuote>
                </Stack.Item>
                <Stack.Divider />
                <Stack.Item textColor="label">
                  协助线缆祭司，让更多人感受线缆蔓的
                  <s>侵蚀</s>温暖拥抱。
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
