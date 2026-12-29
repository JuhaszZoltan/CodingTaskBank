export type Topic = 'code' | 'network' | 'hardware';

export const TOPICS: readonly Topic[] = ['code', 'network', 'hardware'];

export const TOPIC_LABELS: Record<Topic, string> = {
  code: 'Programozás',
  network: 'Hálózat',
  hardware: 'Hardver',
};

export interface Word {
  readonly id: number;
  readonly english: string;
  readonly hungarian: string;
  readonly topic: Topic;
  readonly known: boolean;
}

export const START_WORDS: readonly Word[] = [
  { id: 1, english: 'loop', hungarian: 'ciklus', topic: 'code', known: false },
  { id: 2, english: 'to fetch', hungarian: 'lekérni', topic: 'network', known: false },
  { id: 3, english: 'array', hungarian: 'tömb', topic: 'code', known: false },
  { id: 4, english: 'fan', hungarian: 'ventilátor', topic: 'hardware', known: false },
  { id: 5, english: 'bandwidth', hungarian: 'sávszélesség', topic: 'network', known: false },
  { id: 6, english: 'to inherit', hungarian: 'örökölni', topic: 'code', known: false },
  { id: 7, english: 'motherboard', hungarian: 'alaplap', topic: 'hardware', known: false },
  { id: 8, english: 'firewall', hungarian: 'tűzfal', topic: 'network', known: false },
  { id: 9, english: 'power supply', hungarian: 'tápegység', topic: 'hardware', known: false },
  { id: 10, english: 'exception', hungarian: 'kivétel', topic: 'code', known: false },
];
