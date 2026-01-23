# CLAUDE.md - AI Assistant Guide for LearnHub

> **Last Updated**: 2026-01-23
> **Project Status**: Phase 1 - Foundation (Early Development)
> **Current Branch**: claude/claude-md-mkq4gp6da3bdpdh7-6ssnP

## 🎯 Project Overview

LearnHub is an interactive educational platform designed to make learning engaging and accessible. The project is in its **early foundation phase**, with the repository structure defined but not yet implemented.

### Core Mission
- Provide gamified, interactive learning experiences
- Support multiple subjects with adaptive content delivery
- Track learner progress and achievements
- Ensure accessibility across all devices

## 📊 Current State

### What Exists
- ✅ Project documentation (README.md, Structure file)
- ✅ Planned architecture and tech stack
- ✅ Git repository with initial commits

### What Needs to Be Built
- ⏳ Entire source code structure (src/, public/, etc.)
- ⏳ Package.json and dependency management
- ⏳ Build configuration (Vite)
- ⏳ TypeScript configuration
- ⏳ Component library
- ⏳ Testing infrastructure
- ⏳ CI/CD pipelines

## 🏗️ Architecture & Tech Stack

### Frontend (Primary Focus)
```
Technology          Purpose                 Status
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
React 18+           UI Framework            Planned
TypeScript          Type Safety             Planned
Tailwind CSS        Styling                 Planned
Redux Toolkit       State Management        Planned
React Router        Navigation              Planned
Headless UI/Radix   Component Primitives    Planned
Vite                Build Tool              Planned
```

### Backend (Future Implementation)
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: PostgreSQL + Prisma ORM
- **Auth**: JWT with refresh tokens
- **Storage**: AWS S3 or Cloudinary

### Development Tools
- **Testing**: Jest + React Testing Library
- **Linting**: ESLint + Prettier
- **Git Hooks**: Husky + lint-staged
- **Package Manager**: npm (preferred) or yarn

## 📁 Target Directory Structure

```
learnhub/
├── public/                    # Static assets
│   ├── favicon.ico
│   └── index.html
├── src/
│   ├── components/           # React components
│   │   ├── common/          # Shared/reusable components
│   │   ├── lessons/         # Lesson-specific components
│   │   ├── quiz/            # Quiz and assessment components
│   │   └── navigation/      # Nav, header, sidebar components
│   ├── pages/               # Page-level components
│   │   ├── Dashboard.tsx
│   │   ├── Lesson.tsx
│   │   └── Profile.tsx
│   ├── hooks/               # Custom React hooks
│   ├── utils/               # Utility functions
│   ├── types/               # TypeScript type definitions
│   ├── store/               # Redux store configuration
│   ├── styles/              # Global styles and Tailwind config
│   └── App.tsx              # Root application component
├── docs/                    # Documentation
│   ├── CONTRIBUTING.md
│   ├── API.md
│   └── DEPLOYMENT.md
├── tests/                   # Test files
├── .github/                 # GitHub workflows and templates
│   ├── workflows/
│   └── ISSUE_TEMPLATE/
├── package.json
├── tsconfig.json
├── tailwind.config.js
├── vite.config.ts
└── README.md
```

## 🎨 Coding Standards & Conventions

### TypeScript Guidelines

1. **Always use TypeScript** - No `.js` or `.jsx` files
2. **Prefer interfaces over types** for object shapes
   ```typescript
   // ✅ Good
   interface User {
     id: string;
     name: string;
     email: string;
   }

   // ❌ Avoid
   type User = {
     id: string;
     name: string;
     email: string;
   }
   ```

3. **Use strict mode** - Ensure `strict: true` in tsconfig.json
4. **Avoid `any`** - Use `unknown` or proper types
5. **Export types separately** when used across files

### React Component Guidelines

1. **Functional Components Only** - No class components
2. **Use TypeScript for props**
   ```typescript
   interface ButtonProps {
     label: string;
     onClick: () => void;
     variant?: 'primary' | 'secondary';
     disabled?: boolean;
   }

   export const Button: React.FC<ButtonProps> = ({ label, onClick, variant = 'primary', disabled = false }) => {
     // Component logic
   };
   ```

3. **Component File Naming**
   - Use PascalCase: `UserProfile.tsx`, `LessonCard.tsx`
   - One component per file (exceptions for tiny sub-components)
   - Index files for folder exports: `components/common/index.ts`

4. **Component Organization**
   ```typescript
   // 1. Imports
   import React, { useState, useEffect } from 'react';
   import { useSelector } from 'react-redux';

   // 2. Types/Interfaces
   interface Props { ... }

   // 3. Component
   export const MyComponent: React.FC<Props> = (props) => {
     // 3a. Hooks
     const [state, setState] = useState();

     // 3b. Event handlers
     const handleClick = () => { ... };

     // 3c. Effects
     useEffect(() => { ... }, []);

     // 3d. Render
     return ( ... );
   };
   ```

5. **Custom Hooks**
   - Prefix with `use`: `useAuth`, `useLessonProgress`
   - Place in `src/hooks/` directory
   - Document parameters and return values

### Styling Guidelines

1. **Tailwind CSS First** - Use utility classes
2. **Custom CSS** - Only when Tailwind is insufficient
3. **Responsive Design** - Mobile-first approach
4. **Dark Mode** - Plan for dark mode support from the start
5. **Accessibility** - Follow WCAG 2.1 AA standards

### State Management

1. **Redux Toolkit** for global state
2. **Local state** (useState) for component-specific state
3. **React Context** for theme, auth, i18n
4. **Slice Structure**
   ```
   src/store/
   ├── index.ts              # Store configuration
   ├── slices/
   │   ├── authSlice.ts
   │   ├── lessonSlice.ts
   │   └── userSlice.ts
   └── hooks.ts              # Typed hooks (useAppDispatch, useAppSelector)
   ```

## 🧪 Testing Standards

### Unit Tests
- **Coverage Target**: Minimum 80%
- **Location**: `__tests__` folder alongside components or `tests/` directory
- **Naming**: `ComponentName.test.tsx`
- **Focus**: Component logic, custom hooks, utility functions

### Integration Tests
- Test user workflows and component interactions
- Mock external dependencies (API calls, localStorage)

### Test Structure
```typescript
describe('ComponentName', () => {
  describe('when rendering', () => {
    it('should display the correct title', () => {
      // Test implementation
    });
  });

  describe('when user clicks button', () => {
    it('should trigger the callback', () => {
      // Test implementation
    });
  });
});
```

## 📝 Git Workflow & Conventions

### Branch Naming
- **Feature branches**: `feature/feature-name`
- **Bug fixes**: `fix/bug-description`
- **Claude AI branches**: `claude/description-sessionid`
- **Never push to**: `main` or `master` directly

### Commit Messages
Follow Conventional Commits specification:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, missing semi-colons, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Examples**:
```bash
feat(quiz): add multiple choice question component
fix(auth): resolve token refresh race condition
docs: update CLAUDE.md with testing guidelines
refactor(components): extract common button styles
test(lessons): add unit tests for LessonCard
chore(deps): update React to 18.3.0
```

### Pull Request Guidelines
1. **Clear title** following commit message format
2. **Description** must include:
   - What changed and why
   - How to test
   - Screenshots (for UI changes)
   - Breaking changes (if any)
3. **Link to issues** using GitHub keywords (Closes #123)
4. **Request reviews** from appropriate team members

## 🤖 AI Assistant Best Practices

### When Starting Work

1. **Read existing code first** - Never propose changes without reading
2. **Check current phase** - Understand what's implemented vs planned
3. **Use TodoWrite tool** - For complex multi-step tasks
4. **Ask for clarification** - When requirements are ambiguous

### Development Approach

1. **Incremental Changes**
   - Build features step-by-step
   - Test after each significant change
   - Commit frequently with clear messages

2. **Avoid Over-Engineering**
   - Don't add features not requested
   - Keep solutions simple and focused
   - Only add error handling where necessary
   - No premature abstractions

3. **Code Quality**
   - Follow existing patterns in the codebase
   - Maintain consistent formatting
   - Add comments only for complex logic
   - Use meaningful variable names

4. **Security Awareness**
   - Prevent XSS, SQL injection, command injection
   - Validate user input at boundaries
   - Never commit secrets or API keys
   - Use environment variables for config

### File Operations

1. **Prefer editing over creating** - Always edit existing files when possible
2. **Read before write** - Use Read tool before Edit/Write
3. **Use specialized tools**:
   - Read (not `cat`)
   - Edit (not `sed`)
   - Write (not `echo >`)
   - Grep (not bash `grep`)
   - Glob (not `find`)

### Testing Workflow

1. **Write tests for new features** - Unit tests are required
2. **Run tests before committing**
   ```bash
   npm test
   npm run lint
   npm run build
   ```
3. **Fix all errors** - Don't commit failing tests or lint errors

### Communication

1. **Be concise** - This is a CLI environment
2. **No emojis** - Unless explicitly requested
3. **Use markdown** - For formatting in responses
4. **Reference code with line numbers** - `src/App.tsx:42`

## 🚨 Common Pitfalls to Avoid

### ❌ Don't Do This
- ❌ Create files without reading existing structure
- ❌ Use `any` type in TypeScript
- ❌ Commit without testing
- ❌ Add features not requested
- ❌ Skip error handling at system boundaries
- ❌ Create documentation files proactively
- ❌ Use inline styles instead of Tailwind
- ❌ Ignore accessibility requirements
- ❌ Hardcode values that should be configurable
- ❌ Write class components

### ✅ Do This Instead
- ✅ Read existing code patterns first
- ✅ Use proper TypeScript types
- ✅ Test before committing
- ✅ Focus on requested changes only
- ✅ Validate at input boundaries
- ✅ Update docs only when asked
- ✅ Use Tailwind utility classes
- ✅ Include ARIA labels and semantic HTML
- ✅ Use environment variables
- ✅ Write functional components

## 📚 Resources & References

### Documentation to Reference
- [React 18 Docs](https://react.dev)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Redux Toolkit](https://redux-toolkit.js.org/)
- [React Router](https://reactrouter.com/)
- [Vite Guide](https://vitejs.dev/guide/)

### Project-Specific Docs
- **README.md** - Project overview and getting started
- **docs/CONTRIBUTING.md** - Contribution guidelines (to be created)
- **docs/API.md** - API documentation (to be created)
- **docs/DEPLOYMENT.md** - Deployment guide (to be created)

## 🎯 Current Development Priorities

### Phase 1: Foundation (Current Phase)
Priority tasks for AI assistants:

1. **Project Setup**
   - [ ] Initialize npm project and package.json
   - [ ] Configure TypeScript (tsconfig.json)
   - [ ] Set up Vite build configuration
   - [ ] Configure Tailwind CSS
   - [ ] Set up ESLint and Prettier

2. **Basic Structure**
   - [ ] Create directory structure as defined
   - [ ] Set up basic routing with React Router
   - [ ] Create initial page components (Dashboard, Lesson, Profile)
   - [ ] Build common UI components (Button, Input, Card)

3. **Development Environment**
   - [ ] Configure testing framework (Jest + RTL)
   - [ ] Set up Husky git hooks
   - [ ] Create GitHub workflows for CI/CD
   - [ ] Add development scripts to package.json

### Phase 2: Core Features (Next)
- User authentication system
- Lesson content management
- Quiz/assessment system
- Progress tracking

### Phase 3: Advanced Features (Future)
- Gamification (points, badges, leaderboards)
- Social features
- Offline support
- Mobile app (React Native)

## 🔄 Keeping This Document Updated

This CLAUDE.md file should be updated when:
- Project structure changes significantly
- New conventions or patterns are adopted
- Tech stack changes or upgrades
- Development phase transitions
- New tools or workflows are introduced

**AI Assistants**: If you make significant architectural changes, update this file accordingly and mention it in your commit message.

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────────────┐
│ QUICK REFERENCE - AI ASSISTANT                          │
├─────────────────────────────────────────────────────────┤
│ Project: LearnHub Educational Platform                  │
│ Status:  Phase 1 - Foundation                           │
│ Stack:   React 18 + TypeScript + Tailwind + Redux       │
│                                                          │
│ Before Coding:                                          │
│  1. Read existing files                                 │
│  2. Check project phase and structure                   │
│  3. Plan with TodoWrite for complex tasks               │
│                                                          │
│ While Coding:                                           │
│  • Use TypeScript (strict mode)                         │
│  • Functional components only                           │
│  • Tailwind for styling                                 │
│  • Follow conventional commits                          │
│  • Test before committing                               │
│                                                          │
│ File Naming:                                            │
│  • Components: PascalCase.tsx                           │
│  • Utils: camelCase.ts                                  │
│  • Types: camelCase.types.ts                            │
│  • Tests: ComponentName.test.tsx                        │
│                                                          │
│ Remember:                                               │
│  ✓ Read before write                                    │
│  ✓ Edit over create                                     │
│  ✓ Simple over complex                                  │
│  ✓ Test before commit                                   │
│  ✗ No class components                                  │
│  ✗ No 'any' types                                       │
│  ✗ No unrequested features                              │
└─────────────────────────────────────────────────────────┘
```

---

**Version**: 1.0.0
**Maintained by**: AI Assistants working on LearnHub
**Questions?** Check README.md or ask for clarification
