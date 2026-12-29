import { useBackend, useLocalState } from 'tgui/backend';
import { matchesName } from 'tgui/pinyin'; // 自定义修改：引入档案姓名和职务拼音搜索（BUBBER EDIT）
import { type BatchDisplayData, recordDisplay } from '../../localization/batchThreeDisplay'; // 自定义修改：统一读取医疗与安保档案中的职务显示名（BUBBER EDIT）

import {
  PRINTOUT,
  type SecurityRecord,
  type SecurityRecordsData,
} from './types';

/** We need an active reference and this a pain to rewrite */
export const getSecurityRecord = () => {
  const [selectedRecord] = useLocalState<SecurityRecord | undefined>(
    'securityRecord',
    undefined,
  );
  if (!selectedRecord) return;
  const { data } = useBackend<SecurityRecordsData>();
  const { records = [] } = data;
  const foundRecord = records.find(
    (record) => record.crew_ref === selectedRecord.crew_ref,
  );
  if (!foundRecord) return;

  return foundRecord;
};

// Lazy type union
type GenericRecord = {
  name: string;
  rank: string;
  fingerprint?: string;
  dna?: string;
};

/** Matches search by fingerprint, dna, job, or name */
export const isRecordMatch = (
  record: GenericRecord,
  search: string,
  data: BatchDisplayData,
) => { // 自定义修改：接收档案显示映射，供两个档案界面共用（BUBBER EDIT）
  if (!search) return true;
  const { name, rank, fingerprint, dna } = record;

  switch (true) {
    case matchesName(name, search):
    case matchesName(rank, search):
    case matchesName(recordDisplay(rank, data), search): // 自定义修改：分别匹配姓名及职务原名、显示名，指纹和 DNA 仍仅按原文筛选（BUBBER EDIT）
    case fingerprint?.toLowerCase().includes(search?.toLowerCase()):
    case dna?.toLowerCase().includes(search?.toLowerCase()):
      return true;

    default:
      return false;
  }
};

/** Returns a string header based on print type */
export const getDefaultPrintHeader = (printType: PRINTOUT) => {
  switch (printType) {
    case PRINTOUT.Rapsheet:
      return '档案';
    case PRINTOUT.Wanted:
      return '通缉';
    case PRINTOUT.Missing:
      return '寻人';
  }
};

/** Returns a string description based on print type */
export const getDefaultPrintDescription = (
  name: string,
  printType: PRINTOUT,
) => {
  switch (printType) {
    case PRINTOUT.Rapsheet:
      return `${name}的标准安保档案。`;
    case PRINTOUT.Wanted:
      return `这张海报宣布${name}是纳米传讯通缉的罪犯。如发现其行踪，请立即向安保部门报告。`;
    case PRINTOUT.Missing:
      return `这张海报宣布${name}失踪，纳米传讯正在寻找此人。如发现其行踪，请立即向安保部门报告。`;
  }
};
