<!-- 6618e770-e6b3-414c-bbf5-6c2b88c107f1 bb258d42-1c21-46d7-ae19-c4c3f3161027 -->
# Life Timeline MVP Implementation Plan

## Overview

Create a functional iOS app that displays life chapters on a timeline with a synchronized map view. Users can add/edit chapters and entries, with the map updating as they scroll through their timeline.

## Architecture

**Single Source of Truth:**

- `Models/AppModel.swift` - @Observable class containing all chapters and selected state
- `Models/Chapter.swift` - Chapter model (title, location, coordinates, date range, entries)
- `Models/Entry.swift` - Entry model (title, location, coordinates, date, photos, story text)
- Mock data helper for previews and initial state

**Views Structure:**

- `Views/TimelineView.swift` - Main screen with map + scrollable chapter list
- `Views/MapHeaderView.swift` - Fixed map at top showing chapter pins
- `Views/ChapterCardView.swift` - Individual chapter card in timeline
- `Views/ChapterDetailView.swift` - Chapter details with entry list
- `Views/EntryDetailView.swift` - Entry details with photos and story
- `Views/AddChapterSheet.swift` - Form to create/edit chapters
- `Views/AddEntrySheet.swift` - Form to create/edit entries

**Helpers:**

- `Helpers/LocationHelper.swift` - Location search and coordinate utilities
- `Helpers/DateFormatter+Extensions.swift` - Date formatting utilities

## Key Features to Implement

### 1. Data Models

- Chapter model with Identifiable, location (city name + CLLocationCoordinate2D), date range, entries array
- Entry model with Identifiable, title, location, date/time, photos (URLs), story text
- AppModel with @Observable, chapters array, selectedChapter property

### 2. Timeline View (Main Screen)

- Fixed MapHeaderView at top (200-250pt height) using MapKit with annotations
- ScrollView containing LazyVStack of ChapterCardView
- Track scroll position to update map focus
- Floating "+" button to add new chapter
- Optional playback button stub (UI only for MVP)

### 3. Map Synchronization

- Display pins for all chapter locations
- As user scrolls timeline, update map region to focus on visible chapter
- Highlight selected chapter's pin with different style
- Smooth map animation when selection changes

### 4. Chapter Management

- ChapterCardView displays: title, location, date range, up to 5 entry thumbnails
- Tap card to navigate to ChapterDetailView
- ChapterDetailView shows header + list of entries
- "Add Entry" button in detail view
- Edit/Delete actions via context menu or toolbar

### 5. Entry Management

- Entry list items show thumbnail, title, date, location
- Tap to navigate to EntryDetailView
- EntryDetailView displays photo carousel, location mini-map, story text
- Edit/Delete actions available

### 6. Add/Edit Forms

- AddChapterSheet: title, start/end date pickers, location search field, description
- AddEntrySheet: title, date picker, location search, photo picker (PhotosPicker), story text area
- Both use @Environment(AppModel) to add/update data
- Form validation for required fields

### 7. Mock Data

- Create 3-4 sample chapters (e.g., "Tokyo Years", "University Days", "London Adventures")
- Each chapter contains 3-5 sample entries with mock photos
- Use sample coordinates for different cities
- Initialize AppModel with mock data for demo

## Implementation Order

1. **Setup Models** - Create Chapter, Entry, AppModel with mock data
2. **Timeline Core** - Build TimelineView with basic chapter list
3. **Map Integration** - Add MapHeaderView with pins and synchronization
4. **Navigation** - Implement chapter and entry detail views
5. **Forms** - Create add/edit sheets with basic form fields
6. **Polish** - Add styling, animations, and SwiftUI previews for all views

## Technical Considerations

- Use MapKit with MapCameraPosition for iOS 17+ map control
- ScrollViewReader for programmatic scrolling (playback stub)
- PhotosPicker for native photo selection
- MKLocalSearchCompleter for location search
- Environment injection for AppModel throughout view hierarchy
- Each view includes a Preview with mock data

## Out of Scope (MVP)

- Data persistence (Core Data/SQLite) - will use in-memory only
- Actual playback animation - just show button UI
- Video support - photos only
- Advanced features from mockups: statistics, tags, voice notes, smart suggestions
- Export functionality

### To-dos

- [ ] Create data models (Chapter, Entry, AppModel) with mock data helper
- [ ] Build TimelineView with ChapterCardView components and scrollable list
- [ ] Implement MapHeaderView with pins and scroll-based synchronization
- [ ] Create ChapterDetailView and EntryDetailView with navigation
- [ ] Build AddChapterSheet and AddEntrySheet with form fields and validation
- [ ] Add styling, animations, and SwiftUI previews for all views