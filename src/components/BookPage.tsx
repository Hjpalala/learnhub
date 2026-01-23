import React from 'react';
import { BookPage as BookPageType, Language } from '../types/book';

interface BookPageProps {
  page: BookPageType;
  language: Language;
  pageNumber: number;
}

export const BookPage: React.FC<BookPageProps> = ({ page, language, pageNumber }) => {
  const getText = () => {
    switch (language) {
      case 'spanish':
        return page.textSpanish;
      case 'english':
        return page.textEnglish;
      case 'kiche':
        return page.textKiche;
      default:
        return page.textEnglish;
    }
  };

  return (
    <div className="book-page">
      <div className="book-page-content">
        <div className="book-page-image">
          <img
            src={page.imagePath}
            alt={`Page ${pageNumber + 1}`}
            onError={(e) => {
              const target = e.target as HTMLImageElement;
              target.src = 'data:image/svg+xml,%3Csvg xmlns="http://www.w3.org/2000/svg" width="400" height="300"%3E%3Crect fill="%23f0f0f0" width="400" height="300"/%3E%3Ctext x="50%25" y="50%25" dominant-baseline="middle" text-anchor="middle" font-family="sans-serif" font-size="18" fill="%23999"%3EImage placeholder%3C/text%3E%3C/svg%3E';
            }}
          />
        </div>
        <div className="book-page-text">
          <p>{getText()}</p>
        </div>
      </div>
      <div className="book-page-number">
        {pageNumber + 1}
      </div>
    </div>
  );
};
