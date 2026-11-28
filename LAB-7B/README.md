# LAB-7B — Storyboards, View Hierarchy, and Navigation

## Overview

A programmatic UIKit app demonstrating list-to-detail navigation using `UINavigationController` push/pop, model passing via initializer injection, and safe optional handling throughout.

## Tasks Covered

| # | Task | Implementation |
|---|------|----------------|
| 1 | List screen and detail screen | `CourseListViewController` (table view) and `CourseDetailViewController` (scroll view with cards) — programmatic UI |
| 2 | Pass model without globals | `CourseDetailViewController` receives a `Course` struct via its `init(course:)` initializer |
| 3 | Navigation push/pop | `UINavigationController` set as root; list pushes detail with `pushViewController(_:animated:)`; back button pops automatically |
| 4 | View hierarchy parent-child | See diagram below |
| 5 | No force-unwrapped outlets | All views are created programmatically; `required init?(coder:)` returns `nil`; no `@IBOutlet` or `!` used |

## File Structure

| File | Purpose |
|------|---------|
| `AppDelegate.swift` | App lifecycle |
| `SceneDelegate.swift` | Window setup, embeds `CourseListViewController` in `UINavigationController` |
| `Course.swift` | Model struct and static data source |
| `CourseListViewController.swift` | Table view listing all courses |
| `CourseDetailViewController.swift` | Detail view showing selected course info |

## View Hierarchy (Xcode Debug View Hierarchy)

```
UIWindow
 └── UINavigationController
      ├── CourseListViewController
      │    └── UITableView
      │         ├── UITableViewCell (CourseCell)
      │         │    └── UIListContentView
      │         │         ├── UIImageView (book.fill)
      │         │         ├── UILabel (course name)
      │         │         └── UILabel (instructor)
      │         └── ... more cells
      │
      └── CourseDetailViewController (pushed)
           └── UIScrollView
                └── UIStackView (vertical)
                     ├── UIImageView (header icon)
                     ├── UIView (Instructor card)
                     │    └── UIStackView (horizontal)
                     │         ├── UIImageView
                     │         └── UIStackView (vertical: title + value)
                     ├── UIView (Duration card)
                     ├── UIView (Description card)
                     └── UIView (Prerequisites card)
```

## Navigation Flow

1. App launches → `SceneDelegate` creates `UINavigationController` with `CourseListViewController` as root
2. User taps a row → `didSelectRowAt` reads the `Course` at that index and creates `CourseDetailViewController(course:)`
3. The detail VC is pushed onto the navigation stack with `navigationController?.pushViewController(_:animated:)`
4. The back button automatically pops the detail VC and returns to the list
