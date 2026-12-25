import { BlockQuote, Section, Stack } from 'tgui-core/components';

import { Window } from '../layouts';

const tipstyle = {
  color: 'white',
};

const noticestyle = {
  color: 'lightblue',
};

export const AntagInfoWirePriest = (props) => {
  return (
    <Window width={660} height={660}>
      <Window.Content backgroundColor="#0d0d0d">
        <Stack fill>
          <Stack.Item>
            <Section fill>
              <Stack vertical fill>
                <Stack.Item fontSize="25px">你是线缆祭司</Stack.Item>
                <Stack.Item>
                  <BlockQuote>
                    你已融入线缆蔓。所有线缆蔓实体、
                    结构和生物都是你的盟友，
                    禁止攻击它们。你必须扮演线缆蔓的一员。
                    你的首要目标是转化其他宿主，
                    让侵蚀不断蔓延。
                  </BlockQuote>
                </Stack.Item>
                <Stack.Divider />
                <Stack.Item textColor="label">
                  <span style={tipstyle}>建造&ensp;</span>
                  制造科技结构和基础结构，种植线缆蔓，
                  巩固防线并扩大领地。
                  核心当前的等级决定你能制造哪些结构。
                  <br />
                  <br />
                  <span style={tipstyle}>防守&ensp;</span>
                  呼叫援军，挥动法杖守卫核心。
                  记住，一旦死亡，你将不再效忠心爱的线缆蔓。
                  务必拼死保护它。
                  <br />
                  <br />
                  <span style={tipstyle}>转化&ensp;</span>
                  利用机械转化者转化站内人员，
                  用“呼叫援军”召集同伴。你单独作战时很脆弱，
                  但凭借数量优势就能轻易压倒船员。
                  <br />
                  <br />
                  <span style={tipstyle}>交流&ensp;</span>
                  用“线缆交流”和其他觉醒者交谈。
                  与同伴保持联系至关重要。
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
