---
name: FactorySense Design Narrative
colors:
  surface: '#f7f9fc'
  surface-dim: '#d8dadd'
  surface-bright: '#f7f9fc'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f4f7'
  surface-container: '#eceef1'
  surface-container-high: '#e6e8eb'
  surface-container-highest: '#e0e3e6'
  on-surface: '#191c1e'
  on-surface-variant: '#44474d'
  inverse-surface: '#2d3133'
  inverse-on-surface: '#eff1f4'
  outline: '#75777e'
  outline-variant: '#c5c6ce'
  surface-tint: '#4f5e7f'
  primary: '#00030f'
  on-primary: '#ffffff'
  primary-container: '#0b1d3a'
  on-primary-container: '#7585a8'
  inverse-primary: '#b6c7ec'
  secondary: '#ab3500'
  on-secondary: '#ffffff'
  secondary-container: '#fe6a34'
  on-secondary-container: '#5d1900'
  tertiary: '#000502'
  on-tertiary: '#ffffff'
  tertiary-container: '#002315'
  on-tertiary-container: '#009869'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d7e2ff'
  primary-fixed-dim: '#b6c7ec'
  on-primary-fixed: '#091b38'
  on-primary-fixed-variant: '#374766'
  secondary-fixed: '#ffdbd0'
  secondary-fixed-dim: '#ffb59d'
  on-secondary-fixed: '#390c00'
  on-secondary-fixed-variant: '#832600'
  tertiary-fixed: '#6ffbbe'
  tertiary-fixed-dim: '#4edea3'
  on-tertiary-fixed: '#002113'
  on-tertiary-fixed-variant: '#005236'
  background: '#f7f9fc'
  on-background: '#191c1e'
  surface-variant: '#e0e3e6'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  title-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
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
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.04em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  margin-mobile: 16px
  gutter-mobile: 12px
  container-padding: 20px
  stack-sm: 4px
  stack-md: 16px
  stack-lg: 24px
---

## Brand & Style
The brand personality is **Modern Industrial**. It bridges the gap between the rugged reliability of a factory floor and the sophisticated precision of enterprise HRIS software. The design system prioritizes high trust, structural integrity, and professional efficiency.

The visual style is **Corporate / Modern** with a slight **Technical** lean. It uses a clean, minimal aesthetic to reduce cognitive load for users in fast-paced environments. The interface should feel stable, utilitarian, and authoritative, ensuring factory staff and administrators feel a sense of security and clarity in every interaction.

## Colors
The palette is rooted in a deep, authoritative **Deep Navy** primary, signifying enterprise stability. **Safety Orange** is utilized as a high-visibility accent color reserved exclusively for critical industrial actions, such as clocking in/out or urgent alerts.

- **Primary (Deep Navy):** Used for navigation headers, primary structural elements, and high-level typography.
- **Accent (Safety Orange):** Dedicated to high-priority calls to action and "active" status indicators.
- **Surface & Background:** A clean hierarchy using White for primary cards and Light Gray for the global background to define clear boundaries.
- **Semantic:** Emerald Green for successful attendance logs and Crimson Red for scheduling conflicts or errors.

## Typography
The system uses **Inter** for its exceptional legibility and systematic, utilitarian feel. The hierarchy is "top-heavy" to ensure that key data points (like shift times and employee IDs) are immediately scannable.

- **Headlines:** Use Bold or Semi-Bold weights with slight negative letter-spacing for a compact, engineered look.
- **Body:** Minimum 14px for accessibility. Use Medium weight for secondary data points to maintain contrast against the light gray backgrounds.
- **Labels:** Uppercase styles should be used sparingly for small metadata labels to evoke a "stamped" industrial feel.

## Layout & Spacing
This design system utilizes an **8px grid system** tailored for Android mobile environments. The layout follows a fluid-width model within defined side margins.

- **Margins:** A standard 16px horizontal margin for mobile screens.
- **Touch Targets:** All interactive elements must maintain a minimum 48x48dp touch area to accommodate users who may be wearing protective gear or working in motion.
- **Vertical Rhythm:** Use 24px (stack-lg) to separate major sections/cards and 16px (stack-md) for internal card padding.

## Elevation & Depth
Depth is conveyed through **Tonal Layers** supplemented by **Ambient Shadows**. This creates a clear physical metaphor of sheets of paper or panels on a dashboard.

- **Level 0 (Background):** Light Gray (#F5F7FA) surface.
- **Level 1 (Cards/Basics):** White surface with a soft, 4px blur shadow (10% opacity) to provide subtle separation.
- **Level 2 (Active/Modals):** White surface with an 8px blur shadow (15% opacity) to indicate temporary overlay or high-priority focus.
- **Outlines:** Use 1px borders in a soft neutral (#E2E8F0) for non-elevated interactive elements like input fields.

## Shapes
The shape language is **Rounded** but disciplined. It avoids the playfulness of fully circular "pill" shapes in favor of a structural 8px to 12px radius.

- **Standard (8px):** Applied to buttons, input fields, and small UI components.
- **Large (12px):** Applied to container cards and bottom sheet surfaces.
- **Consistency:** All corners should be geometric and consistent to maintain the "Industrial" precision.

## Components
Consistent component behavior ensures the HRIS feels like a singular, reliable tool.

- **Buttons:**
    - *Primary:* Deep Navy background, white text. High-contrast, 8px radius.
    - *Action (Clock-In):* Safety Orange background, white text. Bold weight.
    - *States:* Use a 10% black overlay for Pressed states and 40% opacity for Disabled.
- **Input Fields:** Outlined style with 1px border. Floating labels are mandatory to maintain context during data entry. The border color shifts to Deep Navy on focus.
- **Attendance Cards:** High-contrast white cards with a 12px radius. Use a 4px left-border accent (Emerald or Orange) to denote status at a glance.
- **Bottom Navigation:** A solid white bar with 0.5dp top stroke. Icons use Deep Navy for the active state and a muted Slate for inactive states.
- **Chips/Badges:** Small, 4px rounded indicators with low-saturation background tints (e.g., light green background with dark green text) for shift types or department tags.
- **List Items:** 72dp height for standard employee list items to ensure clear separation and easy tapping in factory settings.