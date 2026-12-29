import { createSearch } from 'tgui-core/string';
import phrases from './phrases.json';
import readings from './readings.json';

type Label = string | null | undefined;
type Phrase = { word: string; syllables: string[][] };
type Token = { literal: string; sounds?: string[] };
type IndexedName = { tokens: Token[]; initials: string };

const pronunciations = new Map<string, string[]>();
const phrasesByFirst = new Map<string, Phrase[]>();
const names = new Map<string, IndexedName>();
const cacheKeys: string[] = [];
const cacheLimit = 16384;
let oldest = 0;

function alternatives(sounds: string[]) {
  return Array.from(new Set([...sounds, ...sounds.map((sound) => sound[0])]));
}

// The JSON is part of the existing cached TGUI bundle. Expand it only on demand.
function loadDictionary() {
  for (const [group, characters] of Object.entries(readings)) {
    const sounds = alternatives(group.split(' '));
    for (const character of characters) {
      pronunciations.set(character, sounds);
    }
  }
  for (const [word, reading] of Object.entries(phrases)) {
    const syllables = reading.split(' ').map((sound) => alternatives([sound]));
    const first = Array.from(word)[0];
    const entries = phrasesByFirst.get(first) ?? [];
    entries.push({ word, syllables });
    entries.sort((a, b) => b.syllables.length - a.syllables.length);
    phrasesByFirst.set(first, entries);
  }
}

function indexName(label: string): IndexedName {
  const cached = names.get(label);
  if (cached) return cached;
  if (!pronunciations.size) loadDictionary();

  const text = label.toLowerCase();
  const tokens: Token[] = [];
  let initials = '';
  let hasReading = false;
  let offset = 0;
  let phrase: Phrase | undefined;
  let syllable = 0;
  for (const literal of text) {
    if (!phrase) {
      phrase = phrasesByFirst
        .get(literal)
        ?.find((entry) => text.startsWith(entry.word, offset));
      syllable = 0;
    }
    offset += literal.length;
    if (literal === ' ') continue;
    const sounds = phrase
      ? phrase.syllables[syllable++]
      : pronunciations.get(literal);
    if (phrase && syllable === phrase.syllables.length) phrase = undefined;
    tokens.push({ literal, sounds });
    initials += literal;
    if (sounds) {
      hasReading = true;
      for (const sound of sounds) {
        if (sound.length === 1) initials += sound;
      }
    }
  }

  const indexed = { tokens, initials: hasReading ? initials : '' };
  if (cacheKeys.length < cacheLimit) {
    cacheKeys.push(label);
  } else {
    names.delete(cacheKeys[oldest]);
    cacheKeys[oldest] = label;
    oldest = (oldest + 1) % cacheLimit;
  }
  names.set(label, indexed);
  return indexed;
}

let lastInput: string | undefined;
let query = '';

/** Match from character boundaries, sharing offsets between alternative readings. */
export function matchesPinyin(
  label: Label,
  input: string,
  prefixOnly = false,
  suffixOnly = false,
): boolean {
  if (!input || typeof label !== 'string' || !label) return false;
  if (input !== lastInput) {
    lastInput = input;
    query = /[a-zü]/i.test(input)
      ? input.toLowerCase().replaceAll('ü', 'v').replaceAll(' ', '')
      : '';
  }
  if (!query || !/\P{ASCII}/u.test(label)) return false;
  const { tokens, initials } = indexName(label);
  if (!initials.includes(query[0])) return false;
  if (!prefixOnly && !suffixOnly && query.length === 1) return true;

  let active: number[] = [];
  for (let i = 0; i < tokens.length; i++) {
    if (!prefixOnly || i === 0) active.push(0);
    const { literal, sounds } = tokens[i];
    const next: number[] = [];
    for (const offset of active) {
      for (let k = -1; k < (sounds?.length ?? 0); k++) {
        const part = k < 0 || !sounds ? literal : sounds[k];
        if (part[0] !== query[offset]) continue;
        const end = offset + part.length;
        if (end >= query.length) {
          if (
            (!suffixOnly || i === tokens.length - 1) &&
            part.startsWith(query.slice(offset))
          ) {
            return true;
          }
        } else if (query.startsWith(part, offset) && !next.includes(end)) {
          next.push(end);
        }
      }
    }
    if (prefixOnly && !next.length) return false;
    active = next;
  }
  return false;
}

export function matchesName(label: Label, input: string) {
  return (
    typeof label === 'string' &&
    (label.toLowerCase().includes(input.toLowerCase()) ||
      matchesPinyin(label, input))
  );
}

/** Hidden list searches use only the first character of the option. */
export function startsWithName(label: Label, input: string) {
  return (
    typeof label === 'string' &&
    (label.toLowerCase().startsWith(input.toLowerCase()) ||
      matchesPinyin(label, input, true))
  );
}

/** The spawn menu restricts * to the last segment and ! to a suffix. */
export function matchesSpawnPinyin(name: string, query: string, mode: string) {
  const label = mode === '*' ? name.slice(name.lastIndexOf('/') + 1) : name;
  return matchesPinyin(label, query, false, mode === '!');
}

/** Keep createSearch's literal fields intact, including non-name fields. */
export function createNameSearch<T>(
  input: string,
  getSearchString: (item: T) => string,
  getLabels?: (item: T) => Label | readonly Label[],
) {
  const raw = createSearch(input, getSearchString);
  const term = input.trim();
  return (item: T) => {
    if (raw(item)) return true;
    if (!getLabels) return matchesPinyin(getSearchString(item), term);
    const labels = getLabels(item);
    return typeof labels === 'string' || labels == null
      ? matchesName(labels, term)
      : labels.some((name) => matchesName(name, term));
  };
}

/** Warm up large catalogues without blocking input. Return a React cleanup. */
export function preparePinyin(labels: readonly Label[]) {
  let cursor = 0;
  const batch = () => {
    const end = Math.min(cursor + 128, labels.length);
    while (cursor < end) {
      const label = labels[cursor++];
      if (typeof label === 'string' && /\P{ASCII}/u.test(label)) indexName(label);
    }
    if (cursor < labels.length) timer = setTimeout(batch, 8);
  };
  let timer = setTimeout(batch, 0);
  return () => clearTimeout(timer);
}
