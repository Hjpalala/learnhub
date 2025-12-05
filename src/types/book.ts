/**
 * Type definitions for the multilingual children's book
 */

export interface BookPage {
  imagePath: string;
  textSpanish: string;
  textEnglish: string;
  textKiche: string;
}

export type Language = 'spanish' | 'english' | 'kiche';

export interface BookState {
  currentPage: number;
  totalPages: number;
  currentLanguage: Language;
}
