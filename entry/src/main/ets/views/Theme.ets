export const PAGE_BG: string = '#F7F2E8';
export const SURFACE: string = '#FFFDF8';
export const INK: string = '#1F2A24';
export const MUTED: string = '#7D776C';
export const BORDER: string = '#E7DFD1';
export const FOREST: string = '#23483C';
export const FOREST_LIGHT: string = '#2F5C4D';
export const AMBER: string = '#D08A42';
export const TERRACOTTA: string = '#B65536';
export const SAGE_BG: string = '#E6EFE9';
export const SAND_BG: string = '#F2E7D5';

const COVER_COLORS: string[] = ['#7D4B3A', '#2F5D50', '#B0763B', '#4D5F7A', '#8C5A6B', '#5B6B45'];
const COVER_LIGHT_COLORS: string[] = ['#A76D5A', '#4E7F70', '#D29A5C', '#7083A1', '#B17C8D', '#82936B'];

export function coverColor(id: number): string {
  return COVER_COLORS[id % COVER_COLORS.length];
}

export function coverLightColor(id: number): string {
  return COVER_LIGHT_COLORS[id % COVER_LIGHT_COLORS.length];
}