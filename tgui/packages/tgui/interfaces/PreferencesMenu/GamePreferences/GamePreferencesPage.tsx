import { binaryInsertWith } from 'common/collections';
import { sortBy } from 'es-toolkit';
import { type ReactNode, useState } from 'react';
import { useBackend } from 'tgui/backend';
import { matchesName } from 'tgui/pinyin'; // 自定义修改：引入游戏设置名称拼音搜索（BUBBER EDIT）
import { Box, Flex, Tooltip } from 'tgui-core/components';

import { features } from '../preferences/features';
import { FeatureValueInput } from '../preferences/features/base';
import type { PreferencesMenuData } from '../types';
import { TabbedMenu } from './TabbedMenu';

type PreferenceChild = {
  name: string;
  children: ReactNode;
};

function binaryInsertPreference(
  collection: PreferenceChild[],
  value: PreferenceChild,
) {
  return binaryInsertWith(collection, value, (child) => child.name);
}

function sortByName(array: [string, PreferenceChild[]][]) {
  return sortBy(array, [([name]) => name]);
}

export function GamePreferencesPage(props) {
  const { data } = useBackend<PreferencesMenuData>();

  const gamePreferences: Record<string, PreferenceChild[]> = {};

  for (const [featureId, value] of Object.entries(
    data.character_preferences.game_preferences,
  )) {
    const feature = features[featureId];

    let nameInner: ReactNode = feature?.name || featureId;

    if (feature?.description) {
      nameInner = (
        <Box
          as="span"
          style={{
            borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
          }}
        >
          {nameInner}
        </Box>
      );
    }

    let name: ReactNode = (
      <Flex.Item grow={1} pr={2} basis={0} ml={2}>
        {nameInner}
      </Flex.Item>
    );

    if (feature?.description) {
      name = (
        <Tooltip content={feature.description} position="bottom-start">
          {name}
        </Tooltip>
      );
    }

    const child = (
      <Flex align="center" key={featureId} pb={2}>
        {name}

        <Flex.Item grow={1} basis={0}>
          {feature ? (
            <FeatureValueInput
              feature={feature}
              featureId={featureId}
              value={value}
            />
          ) : (
            <Box as="b" color="red">
              ……未正确填写！
            </Box>
          )}
        </Flex.Item>
      </Flex>
    );

    const entry = {
      name: feature?.name || featureId,
      children: child,
    };

    const category = feature?.category || 'ERROR';

    gamePreferences[category] = binaryInsertPreference(
      gamePreferences[category] || [],
      entry,
    );
  }

  const [searchText, setSearchText] = useState('');

  const gamePreferenceEntries: [string, ReactNode[]][] = sortByName(
    Object.entries(gamePreferences),
  ).map(([category, preferences]) => {
    return [
      category,
      preferences
        .filter((entry) => {
          return (
            !searchText ||
            searchText.length < 2 ||
            matchesName(entry.name, searchText) // 自定义修改：按设置显示名匹配拼音，保留两字符搜索门槛（BUBBER EDIT）
          );
        })
        .map((entry) => entry.children),
    ];
  });

  return (
    <TabbedMenu
      categoryEntries={gamePreferenceEntries}
      contentProps={{
        fontSize: 1.5,
      }}
      searchText={searchText}
      setSearchText={setSearchText}
    />
  );
}
