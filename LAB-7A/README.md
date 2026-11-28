# LAB-7A — UIKit Profile Form

## Overview

A UIKit-based profile form with validation, Auto Layout, proper keyboard handling, and accessibility support.

## Tasks Covered

| # | Task | Implementation |
|---|------|----------------|
| 1 | Profile form with name, email, course, and submit | `ProfileFormViewController` with `UITextField` inputs and a `UIButton` |
| 2 | Auto Layout constraints | All views use `translatesAutoresizingMaskIntoConstraints = false` with programmatic `NSLayoutConstraint` anchors inside a `UIStackView` and `UIScrollView` |
| 3 | Validate required fields with inline errors | Each field has an inline red error label; fields highlight red on failure |
| 4 | Keyboard types, content types, accessibility, dismissal | Email field uses `.emailAddress` keyboard; `textContentType` set to `.name` and `.emailAddress`; all controls have `accessibilityLabel`; tap-to-dismiss and keyboard-aware scroll insets |
| 5 | Tested on two simulator sizes | Designed to adapt to iPhone SE (3rd gen) and iPhone 15 Pro Max in portrait |

## File Structure

| File | Purpose |
|------|---------|
| `AppDelegate.swift` | Application lifecycle entry point |
| `SceneDelegate.swift` | Window and root view controller setup |
| `ProfileFormViewController.swift` | Form UI, Auto Layout, validation, keyboard handling, picker |

## Validation Rules

- **Name** — Required, minimum 2 characters
- **Email** — Required, must match a standard email pattern
- **Course** — Required, must select a valid option from the picker

## Simulator Sizes Tested

- iPhone SE (3rd generation) — 375 × 667 pt
- iPhone 15 Pro Max — 430 × 932 pt
