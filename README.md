# LearnHub - Educational App

A modern, interactive educational platform built to make learning engaging and accessible.

## 📋 Project Overview

LearnHub is an educational application designed to provide interactive learning experiences across various subjects. The platform focuses on gamified learning, progress tracking, and adaptive content delivery.

## 🚀 Features

### Current Features
- **Multilingual Children's Book**: Interactive book viewer featuring wordplay stories in three languages:
  - Spanish (Español)
  - English
  - K'iche' Maya
- **Language Switching**: Toggle between languages in real-time
- **Page Navigation**: Easy next/previous controls
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile

### Planned Features
- **Interactive Lessons**: Engaging content with quizzes and interactive elements
- **Progress Tracking**: Monitor learning progress and achievements
- **Multi-subject Support**: Mathematics, Science, Languages, and more
- **Gamification**: Points, badges, and leaderboards to motivate learners
- **Offline Support**: Download lessons for offline learning

## 🛠️ Tech Stack

### Frontend
- **Framework**: React 18+ with TypeScript
- **Styling**: CSS3 with custom styles
- **State Management**: React Hooks (useState)
- **Build Tool**: Vite 5+

### Backend (Future)
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: JWT with refresh tokens
- **File Storage**: AWS S3 or Cloudinary

### Development Tools
- **Build Tool**: Vite
- **Testing**: Jest + React Testing Library
- **Code Quality**: ESLint + Prettier
- **Git Hooks**: Husky + lint-staged

## 📁 Project Structure

```
learnhub/
├── public/
│   ├── favicon.ico
│   └── index.html
├── src/
│   ├── components/
│   │   ├── common/
│   │   ├── lessons/
│   │   ├── quiz/
│   │   └── navigation/
│   ├── pages/
│   │   ├── Dashboard.tsx
│   │   ├── Lesson.tsx
│   │   └── Profile.tsx
│   ├── hooks/
│   ├── utils/
│   ├── types/
│   ├── store/
│   ├── styles/
│   └── App.tsx
├── docs/
│   ├── CONTRIBUTING.md
│   ├── API.md
│   └── DEPLOYMENT.md
├── tests/
├── .github/
│   ├── workflows/
│   └── ISSUE_TEMPLATE/
├── package.json
├── tsconfig.json
├── tailwind.config.js
└── README.md
```

## 🏁 Getting Started

### Prerequisites
- Node.js (v18 or higher)
- npm or yarn
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/learnhub.git
   cd learnhub
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start development server**
   ```bash
   npm run dev
   ```

4. **Open your browser**
   Navigate to `http://localhost:3000`

### Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run lint` - Run ESLint
- `npm run format` - Format code with Prettier

### Adding Book Images

The multilingual children's book requires 9 images. See [IMAGES_GUIDE.md](IMAGES_GUIDE.md) for detailed instructions on:
- Required image names and specifications
- Where to place images (`public/images/`)
- Image size and format recommendations
- How placeholders work when images are missing

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](docs/CONTRIBUTING.md) for details.

### How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 Development Roadmap

### Phase 1: Foundation (Current)
- [x] Set up project structure
- [x] Create basic UI components
- [x] Implement multilingual book viewer
- [x] Design system setup
- [ ] Implement routing
- [ ] Add unit tests

### Phase 2: Core Features
- [ ] User authentication
- [ ] Lesson content management
- [ ] Quiz system
- [ ] Progress tracking

### Phase 3: Advanced Features
- [ ] Gamification system
- [ ] Social features
- [ ] Offline support
- [ ] Mobile app (React Native)

## 🐛 Bug Reports

Found a bug? Please open an issue with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🌟 Acknowledgments

- Thanks to all contributors who help make this project better
- Inspired by modern educational platforms and best practices
- Built with love for the learning community

## 📞 Contact

- **Project Maintainer**: [Your Name]
- **Email**: your.email@example.com
- **Twitter**: [@yourusername]

---

⭐ **Star this repository if you find it helpful!**
