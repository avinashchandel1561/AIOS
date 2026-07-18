# UI Design System

## Overview

AIOS uses Material UI as the component foundation with TailwindCSS for custom styling, providing a consistent dark-mode interface.

## Design Tokens

### Colors
- Primary: `#3b82f6` (Blue 500)
- Secondary: `#8b5cf6` (Violet 500)
- Background: `#0f172a` (Slate 900)
- Surface: `#1e293b` (Slate 800)
- Text Primary: `rgba(255, 255, 255, 0.87)`
- Text Secondary: `rgba(255, 255, 255, 0.6)`

### Typography
- Font Family: Inter, system-ui
- H1: 2.5rem / 700
- H2: 2rem / 700
- H3: 1.5rem / 600
- Body: 1rem / 400
- Caption: 0.875rem / 400

### Spacing
- Base unit: 8px
- xs: 4px | sm: 8px | md: 16px | lg: 24px | xl: 32px

### Border Radius
- Default: 12px
- Small: 8px
- Large: 16px
- Full: 9999px

## Page Layout

```
┌─────────────────────────────────────────────┐
│ Sidebar │           Main Content            │
│         │                                   │
│ Nav     │  ┌─────────────────────────────┐  │
│ Items   │  │        Page Header          │  │
│         │  ├─────────────────────────────┤  │
│         │  │                             │  │
│         │  │        Page Content         │  │
│         │  │                             │  │
│         │  └─────────────────────────────┘  │
│         │                                   │
│         │  ┌──────────────────────────────┐ │
│         │  │      AI Chat Panel           │ │
│         │  └──────────────────────────────┘ │
└─────────┴───────────────────────────────────┘
```

## Component Library

- Buttons: Primary, Secondary, Ghost, Danger
- Cards: Elevated, Outlined, Interactive
- Forms: Text fields, Select, Checkbox, Toggle
- Feedback: Toast notifications, Alert banners
- Navigation: Sidebar, Breadcrumbs, Tabs

## Accessibility

- WCAG 2.1 AA compliance target
- Keyboard navigation support
- Screen reader compatibility
- Color contrast ratios > 4.5:1
- Focus indicators on all interactive elements
