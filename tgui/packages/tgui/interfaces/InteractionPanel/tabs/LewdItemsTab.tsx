// THIS IS A BUBBER UI FILE
import { matchesName, matchesPinyin } from 'tgui/pinyin'; // 自定义修改：引入互动栏位与物品名称拼音搜索（BUBBER EDIT）
import { Box, Button, Icon, Stack } from 'tgui-core/components';

import { useBackend } from '../../../backend';
import { interactionDisplay as zh } from '../../../localization/zhInteractionDisplay';
type LewdSlot = {
  img: string;
  name: string;
  item_name: string;
  lewd_slots: LewdSlot[];
  ref_self: string;
  ref_user: string;
};

type LewdItemsTabPropsData = {
  searchText: string;
};

export const LewdItemsTab = (props: LewdItemsTabPropsData) => {
  const { act, data } = useBackend<LewdSlot>();
  const { lewd_slots = [], ref_self, ref_user } = data;
  const { searchText } = props;
  const searchLower = searchText.toLowerCase();

  const filteredSlots = lewd_slots.filter((slot) => {
    const label = zh(slot.name); // 自定义修改：复用提示中的栏位显示名（BUBBER EDIT）
    return (
      `${label} ${slot.name}`.toLowerCase().includes(searchLower) ||
      matchesPinyin(label, searchLower) ||
      matchesPinyin(slot.name, searchLower) ||
      matchesName(slot.item_name, searchLower) // 自定义修改：栏位原名、译名与物品名分别匹配拼音（BUBBER EDIT）
    );
  });

  return (
    <Stack fill>
      {filteredSlots.length > 0 && (
        <Stack fill>
          {filteredSlots.map((slot) => {
            return (
              <Stack.Item key={slot.name}>
                <Button
                  onClick={() =>
                    act('remove_lewd_item', {
                      item_slot: slot.name,
                      selfref: ref_self,
                      userref: ref_user,
                    })
                  }
                  color="pink"
                  tooltip={`${zh(slot.name)}${slot.item_name ? ` - ${slot.item_name}` : ''}`}
                >
                  <Box
                    style={{
                      width: '32px',
                      height: '32px',
                      margin: '0.5em 0',
                    }}
                  >
                    {slot.img ? (
                      <img
                        src={`data:image/png;base64,${slot.img}`}
                        style={{
                          width: '100%',
                          height: '100%',
                        }}
                      />
                    ) : (
                      <Icon
                        name="eye-slash"
                        size={2}
                        ml={0}
                        mt={0.75}
                        style={{
                          textAlign: 'center',
                        }}
                      />
                    )}
                  </Box>
                </Button>
              </Stack.Item>
            );
          })}
        </Stack>
      )}
    </Stack>
  );
};
