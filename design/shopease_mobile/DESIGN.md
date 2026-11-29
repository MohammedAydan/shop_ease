---
name: ShopEase Mobile
colors:
  surface: '#f8f9fd'
  surface-dim: '#d9dade'
  surface-bright: '#f8f9fd'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f3f7'
  surface-container: '#edeef2'
  surface-container-high: '#e7e8ec'
  surface-container-highest: '#e1e2e6'
  on-surface: '#191c1f'
  on-surface-variant: '#454652'
  inverse-surface: '#2e3134'
  inverse-on-surface: '#eff1f5'
  outline: '#757684'
  outline-variant: '#c5c5d4'
  surface-tint: '#4355b9'
  primary: '#24389c'
  on-primary: '#ffffff'
  primary-container: '#3f51b5'
  on-primary-container: '#cacfff'
  inverse-primary: '#bac3ff'
  secondary: '#8b5000'
  on-secondary: '#ffffff'
  secondary-container: '#ff9800'
  on-secondary-container: '#653900'
  tertiary: '#6c3400'
  on-tertiary: '#ffffff'
  tertiary-container: '#8f4700'
  on-tertiary-container: '#ffc7a2'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dee0ff'
  primary-fixed-dim: '#bac3ff'
  on-primary-fixed: '#00105c'
  on-primary-fixed-variant: '#293ca0'
  secondary-fixed: '#ffdcbe'
  secondary-fixed-dim: '#ffb870'
  on-secondary-fixed: '#2c1600'
  on-secondary-fixed-variant: '#693c00'
  tertiary-fixed: '#ffdcc6'
  tertiary-fixed-dim: '#ffb784'
  on-tertiary-fixed: '#301400'
  on-tertiary-fixed-variant: '#713700'
  background: '#f8f9fd'
  on-background: '#191c1f'
  surface-variant: '#e1e2e6'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  title-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '700'
    lineHeight: 22px
  title-md:
    fontFamily: Inter
    fontSize: 15px
    fontWeight: '600'
    lineHeight: 20px
  title-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '500'
    lineHeight: 14px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 0.75rem
  margin: 1rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 0.75rem
  space-lg: 1rem
  space-xl: 1.5rem
---

## Brand & Style

This design system is built for a mobile e-commerce experience that prioritizes clarity, speed, and effortless product discovery. Targeted at everyday mobile shoppers on a 390x844 viewport, the interface evokes a calm, trustworthy, and efficient emotional response—removing visual noise so products, pricing, and actions stand out immediately.

The design system adopts a **Corporate / Modern** style grounded in flat, structured Material 3 principles. Surfaces are crisp and unadorned, relying on clean typography, subtle hairline borders, and disciplined spacing rather than decorative flourishes. Gradients, glassmorphism, neon glows, and heavy drop shadows are strictly excluded.

## Colors

The design system operates in a **light** color mode optimized for high legibility and low visual fatigue.

- **Primary (`#3F51B5` Indigo):** Reserved for primary action buttons, active navigation tabs, product prices, and selected states.
- **Secondary / Accent (`#FF9800` Amber):** Used strictly for star ratings and rating badges to draw quick attention to social proof without competing with primary actions.
- **Background (`#F5F6FA` Light Cool Gray):** The default scaffold background, providing a soft, neutral canvas that separates white product cards.
- **Surface (`#FFFFFF` Pure White):** Used for product cards, bottom sheets, and input fields, paired with a subtle 1px `#E5E7EB` border.
- **Text Hierarchy:** Primary text and headings use `#111827` (Near Black), while secondary descriptions and metadata use `#6B7280` (Muted Slate).
- **Semantic Colors:**
  - **Success (`#16A34A`):** Used for in-stock indicators and added-to-cart confirmations.
  - **Danger (`#DC2626`):** Used for favorite heart icons (active state) and delete/remove actions.

## Typography

The design system uses **Inter** across all typographic roles for its clean, neutral, and highly legible letterforms on mobile screens.

- **Screen Titles (`headline-md`):** 20px Bold (`#111827`) for top-level app bar and section headers.
- **Prices (`title-lg`):** 16px Bold (`#3F51B5`) to make product pricing immediately scannable.
- **Card Titles (`title-md`):** 15px SemiBold (`#111827`) for product names and list item headers.
- **Body & Descriptions (`body-md`):** 14px Regular (`#6B7280`) for product descriptions, reviews, and supporting copy.
- **Labels & Badges (`label-md` / `label-sm`):** 11px–12px Medium for category chips, rating counts, and status tags.

All type sizes are tuned for a 390x844 mobile viewport, ensuring comfortable reading distances without requiring separate desktop scaling.

## Layout & Spacing

The design system uses a **fluid grid** tailored for a 390x844 LTR mobile viewport, ensuring content stretches cleanly within safe horizontal bounds.

- **Screen Margins (`margin`):** 16px (`1rem`) horizontal padding on all screens to frame content comfortably.
- **Grid & List Gaps (`gutter` / `space-md`):** 12px (`0.75rem`) between product grid columns, list items, and internal card padding.
- **Micro Spacing (`space-xs`, `space-sm`):** 4px and 8px for tight groupings such as star ratings next to review counts, or icon-to-label pairs.
- **Section Spacing (`space-lg`, `space-xl`):** 16px and 24px to separate distinct content blocks like category carousels, featured products, and checkout summaries.

## Elevation & Depth

The design system relies on **low-contrast outlines** and **tonal surface separation** rather than drop shadows.

- **Flat Hierarchy:** Cards and containers sit on the `#F5F6FA` background using a `#FFFFFF` surface fill and a crisp 1px `#E5E7EB` border.
- **No Shadows:** Heavy drop shadows, ambient blurs, and glowing effects are strictly omitted to maintain a calm, flat, and fast-rendering Material 3 interface.
- **Modal & Bottom Sheet Separation:** Overlays such as filter sheets or cart confirmations use a subtle `#111827` scrim at 40% opacity behind a `#FFFFFF` surface.

## Shapes

The design system uses a **Rounded** shape language (`roundedness: 2`) to balance modern friendliness with structured precision.

- **Cards & Containers:** 12px (`0.75rem`) border radius on all product cards, banners, and summary boxes.
- **Buttons & Inputs:** 8px (`0.5rem`) border radius for primary action buttons and text fields.
- **Chips & Badges:** Pill-shaped (`9999px`) for category filter chips, stock status badges, and rating pills.

## Components

- **Buttons:** Primary buttons use `#3F51B5` fill with `#FFFFFF` 14px SemiBold text, 8px border radius, and 48px minimum touch height. Secondary buttons use `#FFFFFF` fill with a 1px `#E5E7EB` border and `#111827` text.
- **Product Cards:** `#FFFFFF` surface, 12px border radius, 1px `#E5E7EB` border, and 12px internal padding. Contains a 1:1 or 4:3 product image, 15px SemiBold title (`#111827`), `#FF9800` star rating, and 16px Bold price (`#3F51B5`).
- **Chips:** Pill-shaped filter chips. Unselected state uses `#FFFFFF` with a 1px `#E5E7EB` border and `#6B7280` text; selected state uses `#3F51B5` fill with `#FFFFFF` text.
- **Input Fields:** `#FFFFFF` background, 1px `#E5E7EB` border, 8px border radius, and 14px Regular placeholder text (`#6B7280`). Focused state transitions the border to 1.5px `#3F51B5`.
- **Lists:** Clean vertical stacks with 12px gaps. Cart and order items use `#FFFFFF` cards with a 1px `#E5E7EB` border, quantity steppers, and `#DC2626` delete icons.
- **Checkboxes & Radio Buttons:** Material 3 controls using `#3F51B5` for selected states and `#6B7280` for unselected outlines.
- **Semantic Badges & Icons:** Stock availability and added-to-cart confirmations use `#16A34A` text/icons; favorite hearts (active) and destructive actions use `#DC2626`.