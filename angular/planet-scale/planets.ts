export interface Planet {
  readonly id: number;
  readonly name: string;
  // Nehézségi gyorsulás, m/s². A Földön 9,8.
  readonly gravity: number;
  readonly hasSolidSurface: boolean;
}

export const EARTH_GRAVITY = 9.8;

export const PLANETS: readonly Planet[] = [
  { id: 1, name: 'Merkúr', gravity: 3.7, hasSolidSurface: true },
  { id: 2, name: 'Vénusz', gravity: 8.9, hasSolidSurface: true },
  { id: 3, name: 'Föld', gravity: 9.8, hasSolidSurface: true },
  { id: 4, name: 'Hold', gravity: 1.6, hasSolidSurface: true },
  { id: 5, name: 'Mars', gravity: 3.7, hasSolidSurface: true },
  { id: 6, name: 'Jupiter', gravity: 23.1, hasSolidSurface: false },
  { id: 7, name: 'Szaturnusz', gravity: 9.0, hasSolidSurface: false },
  { id: 8, name: 'Uránusz', gravity: 8.7, hasSolidSurface: false },
  { id: 9, name: 'Neptunusz', gravity: 11.0, hasSolidSurface: false },
];
