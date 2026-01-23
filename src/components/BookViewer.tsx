import React, { useState } from 'react';
import { BookPage } from './BookPage';
import { Language } from '../types/book';
import { BOOK_PAGES } from '../data/bookPages';

export const BookViewer: React.FC = () => {
  const [currentPage, setCurrentPage] = useState(0);
  const [language, setLanguage] = useState<Language>('english');

  const handleNextPage = () => {
    if (currentPage < BOOK_PAGES.length - 1) {
      setCurrentPage(currentPage + 1);
    }
  };

  const handlePreviousPage = () => {
    if (currentPage > 0) {
      setCurrentPage(currentPage - 1);
    }
  };

  const handleLanguageChange = (newLanguage: Language) => {
    setLanguage(newLanguage);
  };

  return (
    <div className="book-viewer">
      <div className="book-header">
        <h1 className="book-title">Multilingual Children's Book</h1>
        <div className="language-selector">
          <button
            className={`language-btn ${language === 'english' ? 'active' : ''}`}
            onClick={() => handleLanguageChange('english')}
          >
            English
          </button>
          <button
            className={`language-btn ${language === 'spanish' ? 'active' : ''}`}
            onClick={() => handleLanguageChange('spanish')}
          >
            Español
          </button>
          <button
            className={`language-btn ${language === 'kiche' ? 'active' : ''}`}
            onClick={() => handleLanguageChange('kiche')}
          >
            K'iche'
          </button>
        </div>
      </div>

      <div className="book-content">
        <BookPage
          page={BOOK_PAGES[currentPage]}
          language={language}
          pageNumber={currentPage}
        />
      </div>

      <div className="book-navigation">
        <button
          className="nav-btn"
          onClick={handlePreviousPage}
          disabled={currentPage === 0}
        >
          ← Previous
        </button>
        <span className="page-indicator">
          Page {currentPage + 1} of {BOOK_PAGES.length}
        </span>
        <button
          className="nav-btn"
          onClick={handleNextPage}
          disabled={currentPage === BOOK_PAGES.length - 1}
        >
          Next →
        </button>
      </div>
    </div>
  );
};
