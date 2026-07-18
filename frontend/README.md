# Frontend - React 19

## Purpose
Single-page application providing the AIOS user interface.

## Responsibilities
- User authentication flows
- Dashboard with module overview
- AI agent chat interface
- Document management
- Task and fitness tracking
- Settings and preferences

## Tech Stack
- **Framework**: React 19
- **Build Tool**: Vite 5
- **State Management**: Redux Toolkit
- **Routing**: React Router 6
- **UI Library**: Material UI 5
- **Styling**: TailwindCSS 3
- **HTTP Client**: Axios
- **Language**: TypeScript 5.5

## Running

```bash
cd frontend
npm install
npm run dev
```

## Structure
```
frontend/src/
├── app/          # App entry, theme, layouts
├── pages/        # Page-level components
├── components/   # Reusable UI components
├── services/     # API client services
├── redux/        # Global state management
├── hooks/        # Custom React hooks
├── utils/        # Utility functions
├── types/        # TypeScript definitions
└── assets/       # Static assets
```
