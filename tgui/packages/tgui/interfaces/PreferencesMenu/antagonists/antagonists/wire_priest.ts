import { type Antagonist, Category } from '../base';

const Wire_Priest: Antagonist = {
  key: 'wirepriest',
  name: '线缆祭司',
  description: [
    `
      你已融入线缆蔓。所有线缆蔓实体、结构和生物都是你的盟友，禁止攻击它们。
      你必须扮演线缆蔓的一员。你的首要目标是转化其他宿主，让侵蚀不断蔓延。
    `,
  ],
  category: Category.Midround,
};

export default Wire_Priest;
