---
name: Lumina Banking System
colors:
  surface: '#f9f9ff'
  surface-dim: '#cfdaf2'
  surface-bright: '#f9f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f0f3ff'
  surface-container: '#e7eeff'
  surface-container-high: '#dee8ff'
  surface-container-highest: '#d8e3fb'
  on-surface: '#111c2d'
  on-surface-variant: '#414755'
  inverse-surface: '#263143'
  inverse-on-surface: '#ecf1ff'
  outline: '#727786'
  outline-variant: '#c1c6d7'
  surface-tint: '#0059c6'
  primary: '#0057c1'
  on-primary: '#ffffff'
  primary-container: '#006ef1'
  on-primary-container: '#fefcff'
  inverse-primary: '#afc6ff'
  secondary: '#0453cd'
  on-secondary: '#ffffff'
  secondary-container: '#356ee7'
  on-secondary-container: '#fefcff'
  tertiary: '#006b29'
  on-tertiary: '#ffffff'
  tertiary-container: '#008735'
  on-tertiary-container: '#f7fff2'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d9e2ff'
  primary-fixed-dim: '#afc6ff'
  on-primary-fixed: '#001a43'
  on-primary-fixed-variant: '#004397'
  secondary-fixed: '#dae2ff'
  secondary-fixed-dim: '#b2c5ff'
  on-secondary-fixed: '#001848'
  on-secondary-fixed-variant: '#0040a2'
  tertiary-fixed: '#69ff87'
  tertiary-fixed-dim: '#3ce36a'
  on-tertiary-fixed: '#002108'
  on-tertiary-fixed-variant: '#00531e'
  background: '#f9f9ff'
  on-background: '#111c2d'
  surface-variant: '#d8e3fb'
typography:
  display:
    fontFamily: Inter
    fontSize: 34px
    fontWeight: '700'
    lineHeight: 41px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 30px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 26px
  headline-md:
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
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '500'
    lineHeight: 14px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  container-margin: 20px
  gutter: 16px
  section-gap: 24px
  stack-sm: 8px
  stack-md: 16px
---

## Brand & Style

The design system is centered on a **Premium Modern Mobile** aesthetic, blending the reliability of institutional banking with the fluidity of high-end consumer technology. It draws inspiration from the precision of fintech leaders to create an experience that feels secure yet effortless.

The design style is a hybrid of **Minimalism** and **Tactile Modernism**. It prioritizes heavy whitespace, high-quality typography, and subtle depth to guide the user's focus toward their financial health. The interface avoids "flatness" by using soft, ambient shadows and layered surfaces that mimic physical cards and sheets, creating a native mobile feel that is both intuitive and prestigious.

The emotional goal is to evoke **Confidence, Clarity, and Control**. Every interaction should feel intentional, reducing the cognitive load of financial management through a spacious and structured visual hierarchy.

## Colors

The palette is anchored by a vibrant **Primary Blue** that signals innovation and trust. The **Deep Blue** secondary is used for high-emphasis states and core branding elements. 

- **Functional Colors:** Income is represented by a crisp Emerald Success green, while expenses and alerts utilize a balanced Danger Red and Warning Orange.
- **Surface Strategy:** The light mode background is a cool Soft Blue Gray, allowing White surfaces to pop as distinct, interactive cards. 
- **Dark Mode:** In dark mode, the system shifts to a Deep Navy (#0F172A). Surfaces transition to a slightly lighter slate to maintain depth, and primary accents gain a subtle glow to ensure accessibility against the dark backdrop.

## Typography

This design system utilizes **Inter** for its systematic clarity and exceptional legibility at small sizes, essential for complex financial data.

- **Scale:** A tight typographic scale ensures data density without clutter. Headlines use a semi-bold weight and negative letter-spacing to create a "locked-in" premium feel.
- **Hierarchy:** Display sizes are reserved for account balances and hero greetings. Body text utilizes a slightly increased line-height to maintain comfort during longer sessions (e.g., reviewing transaction history).
- **Labels:** Small labels are set in medium or semi-bold weights to ensure they remain legible even when used in auxiliary roles like chart legends or micro-copy.

## Layout & Spacing

The layout follows a **Fluid Grid** model optimized for mobile-first interaction, using a 4px base unit.

- **Margins:** A generous 20px side margin ensures content does not feel cramped against the screen edges.
- **Vertical Rhythm:** Content is grouped into logical "sections" with 24px gaps. Internal card spacing is strictly 16px to maintain a cohesive internal structure.
- **Safe Areas:** Design components must respect the top notch/dynamic island and the bottom home indicator, with the bottom navigation bar serving as the primary anchor for the thumb zone.
- **Reflow:** On larger devices (tablets), the single column expands into a multi-pane layout where the sidebar or secondary information (like transaction details) appears alongside the main list.

## Elevation & Depth

Visual hierarchy is achieved through **Ambient Shadows** and **Tonal Layering**. 

1. **Base Layer:** The background is the lowest level (Soft Blue Gray).
2. **Surface Layer:** White cards sit on top of the background with a very soft, diffused shadow (12% opacity, 16px blur) to create a subtle "lift."
3. **Modal/Sheet Layer:** Temporary overlays (Action Sheets) use a higher elevation with a backdrop blur (15px) to dim the background and focus the user's attention.
4. **Interactive States:** Buttons use a slight inner shadow when pressed to simulate physical depression, enhancing the tactile feedback of the UI.

## Shapes

The shape language is **Softly Geometric**, emphasizing approachability.

- **Main Containers:** Core UI cards and primary containers use a **rounded-2xl (16px)** radius.
- **Interactive Elements:** Buttons and input fields use **rounded-xl (12px)** to appear distinct from the cards they sit within.
- **Small Elements:** Chips, badges, and checkboxes use **rounded-md (8px)** or are fully pill-shaped (for status indicators) to provide visual variety and signify their specific utility.

## Components

- **Buttons:** Primary buttons are high-contrast (Primary Blue with White text). They should have a minimum height of 52px for touch accessibility. Secondary buttons use a light-blue ghost style.
- **Cards:** The "Bank Card" component should use a subtle gradient (Primary to Secondary Blue) with a glass-like overlay for the chip and card numbers to mimic premium physical cards.
- **Input Fields:** Use a subtle border (Slate 200) that transforms into a 2px Primary Blue border on focus. Floating labels are preferred to keep context while saving vertical space.
- **Bottom Navigation:** Uses a frosted glass effect (Backdrop Blur) with active states highlighted by the primary blue color and a subtle dot indicator.
- **Chips:** Used for transaction categories (e.g., "Food", "Transport"). These are pill-shaped with low-opacity background tints matching the category's functional color.
- **Transaction Lists:** Use high-contrast icons for vendors, with the amount bolded. Income amounts should be the Success Green color without a "+" prefix, while expenses use the standard Text color.