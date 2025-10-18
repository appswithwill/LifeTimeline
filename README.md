# Life Timeline

A beautiful iOS app that helps you capture and relive the stories of your life through an interactive map and timeline.

## Overview

Life Timeline allows you to organize your life into **Chapters** (major periods like "Tokyo Years" or "University Days") and **Entries** (memorable moments within those chapters). The app features a synchronized map that updates as you scroll through your timeline, providing a visual journey through your memories.

## Features

### Core Functionality (MVP)
- **Chapter Management**: Create, edit, and delete chapters representing periods of your life
- **Entry Management**: Add memorable moments to each chapter with photos, locations, and stories
- **Interactive Timeline**: Scroll through your life's chapters in chronological order
- **Synchronized Map**: Map view that automatically focuses on chapter locations as you scroll
- **Navigation**: Tap chapters to view details and entries
- **Photo Support**: Add up to 5 photos per entry
- **Location Search**: Search for locations when creating chapters and entries

## Architecture

The app follows a simple, clean architecture:

- **Single Source of Truth**: `@Observable AppModel` containing all chapters and state
- **Views**: Feature-first organization with composable SwiftUI views
- **Models**: Simple structs for Chapter and Entry with in-memory storage
- **Helpers**: Utilities for date formatting and location search

## Project Structure

```
LifeTimeline/
├── Models/
│   ├── AppModel.swift         # Observable app state
│   ├── Chapter.swift          # Chapter data model
│   ├── Entry.swift            # Entry data model
│   └── MockData.swift         # Sample data for development
├── Views/
│   ├── TimelineView.swift     # Main timeline screen
│   ├── MapHeaderView.swift    # Fixed map at top
│   ├── ChapterCardView.swift  # Chapter card component
│   ├── ChapterDetailView.swift # Chapter details & entry list
│   ├── EntryDetailView.swift   # Entry details with photos
│   ├── AddChapterSheet.swift   # Create/edit chapter form
│   └── AddEntrySheet.swift     # Create/edit entry form
└── Helpers/
    ├── DateFormatter+Extensions.swift  # Date formatting utilities
    └── LocationHelper.swift            # Location search functionality
```

## Technical Details

- **Platform**: iOS 17.0+
- **Framework**: SwiftUI with Observation framework
- **Map**: MapKit with iOS 17+ APIs
- **Data**: In-memory storage (no persistence in MVP)
- **Photos**: PhotosPicker integration (placeholder icons for MVP)

## Getting Started

1. Open `LifeTimeline.xcodeproj` in Xcode
2. Select a simulator or device
3. Build and run (⌘R)

The app starts with mock data showing sample chapters from different life periods.

## Key Interactions

### Timeline Screen
- Scroll through chapters to see them in chronological order
- The map at the top updates to show the visible chapter's location
- Tap the green `+` button to add a new chapter
- Tap the blue play button for playback mode (stub in MVP)
- Tap any chapter card to view its details

### Chapter Detail Screen
- View chapter information and all entries
- Tap `Add Entry` to create a new memory
- Tap any entry to view its full details
- Use the menu button (•••) to edit or delete the chapter

### Entry Detail Screen
- View photos in a carousel
- See the entry location on a mini map
- Read the full story
- Use the menu button to edit or delete the entry

### Add/Edit Forms
- Fill in required fields (title, location, dates)
- Search for locations with autocomplete
- Add photos using the native photo picker
- Save or cancel your changes

## MVP Scope

### Included
✅ Chapter and entry management
✅ Interactive map synchronized with timeline
✅ Location search with MapKit
✅ Photo selection (placeholder icons)
✅ Navigation between views
✅ Edit and delete functionality
✅ SwiftUI previews for all views
✅ Mock data for demonstration

### Not Included (Future Enhancements)
- Data persistence (Core Data/SQLite)
- Actual playback animation
- Video support
- Export functionality
- Cloud sync
- Authentication
- Statistics and insights
- Tags and categories

## Development

The app uses Xcode's modern build system with automatic file management. All source files in the `LifeTimeline/` directory are automatically included in the build.

### Adding New Features
1. Create new Swift files in the appropriate directory (Models/Views/Helpers)
2. Follow the existing patterns for `@Observable` state management
3. Add SwiftUI previews to all views
4. Keep it simple - no MVVM or complex architectures

### Testing
Run the app in the simulator to test all functionality. The app starts with sample data including:
- Tokyo Years (2018-2022)
- University Days (2011-2016)
- London Adventures (2016-2018)
- Childhood Memories (1995-2011)

## Design References

See the `DESIGN/` folder for mockups:
- `home_timeline.png` - Main timeline view
- `chapter_add.png` - Add chapter form
- `chapter_details.png` - Chapter detail view
- `entry_add.png` - Add entry form
- `entry_details.png` - Entry detail view

## Requirements Document

See `PRD/PRD.md` for the complete product requirements and feature specifications.

## License

Copyright © 2025. All rights reserved.

