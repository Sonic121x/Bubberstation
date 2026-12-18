import { type Feature, type FeatureChoiced, FeatureNumberInput, FeatureTextInput } from '../../base'; // 自定义修改：仅将 FeatureChoiced 作为类型导入，避免生成不存在的运行时引用
import { FeatureDropdownInput } from '../../dropdowns';

export const cursekin_char_slot: Feature<number> = {
  name: '狼人角色槽位',
  description:
    '变身时使用的狼人角色槽位编号，从上到下依次计数。 \
    不会加载该角色的植入物和姓名。选择非狼人角色的槽位时，只切换种族，不加载该角色。',
  component: FeatureNumberInput,
};

export const cursekin_sfx: FeatureChoiced = {
  name: '狼人变身音效',
  description:
    '变身为狼人和恢复原形时播放的音效。',
  component: FeatureDropdownInput,
};

export const cursekin_transform_text: Feature<string> = {
  name: '狼人变身文本',
  description:
    '变身为狼人时显示的文字。末尾会自动加上感叹号。用 %OWNER 代表姓名，%PRONOUN 代表“他的”“她的”等。',
  component: FeatureTextInput,
};

export const cursekin_detransform_text: Feature<string> = {
  name: '狼人复原文本',
  description:
    '从狼人形态恢复原形时显示的文字。末尾会自动加上感叹号。用 %OWNER 代表姓名，%PRONOUN 代表“他的”“她的”等。',
  component: FeatureTextInput,
};
