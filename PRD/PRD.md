📘 Product Requirements Document (PRD)  
App Name: Life Timeline

---

**1\. Brief Statement**

Life Timeline is an iOS app that helps users capture and relive the stories of their lives through an interactive map and timeline.

Each Chapter represents a major period in life (e.g., “Tokyo Years,” “University Days”), linked to a specific city or location, with a defined start and end time.

Each Entry within a chapter captures memorable moments (e.g., “Graduation,” “First Job”), including photos, videos, text, and location.

The app visualizes these moments as a scrollable timeline synchronized with a map, allowing users to see where and when life unfolded — a personal “map of memories.”

The prototype focuses on local data creation and playback — no login, cloud sync, or sharing yet.

---

**2\. Feature List**

🗂 Core Features (Prototype Scope)

| Feature | Description |
| ----- | ----- |
| **1\. Chapter Management** | Users can create, edit, and delete *Chapters* representing periods of life tied to a city or location. Each chapter has: title, location (city & country), start and end dates. |
| **2\. Entry Management** | Within each Chapter, users can add *Entries* (significant events). Each entry includes title, location, start and end dates, photos/videos (optional), and text story (optional). |
| **3\. Timeline View** | Displays all Chapters in chronological order. Scrolling the timeline updates the top map to show the corresponding chapter’s location. Each Chapter shows its title, location, date range, and entries with a single photo thumbnail if available. |
| **4\. Map View** | A static or scroll-linked map view that pins all chapter locations. When a user scrolls the timeline, the map auto-focuses on the chapter’s coordinates. |
| **5\. Playback Mode** | Automatically scrolls through the timeline with smooth transitions on the map — simulating a “journey through life.” Later, this can be exported as a video. |
| **6\. Local Data Persistence** | All Chapters and Entries are stored locally on the device using **Core Data** or **SQLite**. No login or sync required. |
| **7\. Photo & Media Picker** | Ability to attach up to 5 photos or 1 short video per Entry using the native iOS picker. |

---

**3\. Page List**

| Page Name | Purpose |
| ----- | ----- |
| **1\. Timeline Page** | Main screen showing map and scrollable chapter timeline. |
| **2\. Chapter Detail Page** | Displays selected Chapter with summary info, and list of Entries. |
| **3\. Entry Detail Page** | Shows Entry content — title, dates, media, text story, and location. |
| **4\. Add/Edit Chapter Page** | Form to create or edit a Chapter. |
| **5\. Add/Edit Entry Page** | Form to create or edit an Entry. |

---

**4\. Page Flow Diagram (Mermaid Chart)**

| flowchart TD A\[App Launch\] \--\> B\[Timeline Page\] B \--\> C\[Add Chapter Page\] B \--\> D\[Chapter Detail Page\] D \--\> E\[Add Entry Page\] D \--\> F\[Entry Detail Page\] |
| :---- |

---

**5\. Detailed UI Layout Description**

**🧭 1\. Timeline Page (Main Screen)**

Purpose: Show life chapters in chronological order with an interactive map.  
Key UI Elements:

* Top Map View (Fixed Position)  
  * Displays pins for each chapter location.  
  * Highlights the location of the currently visible chapter.  
* Scrollable Timeline (Below Map)  
  * Vertical scroll of Chapter Cards.  
  * Each Chapter Card shows:  
    * Chapter title  
    * Location  
    * Date range (e.g., 2012–2016)  
    * Up to 5 thumbnail images from chapter entries  
  * Tap → opens Chapter Detail Page.  
* Floating Action Button (FAB): “+”  
  * Opens Add Chapter Page.  
* Playback Button (▶️)  
  * Starts Playback Mode animation.

---

**📖 2\. Chapter Detail Page**

Purpose: View chapter summary and related entries.  
Key UI Elements:

* Header Section:  
  * Chapter title  
  * Location  
  * Date Range  
* Entries List:  
  * Each item shows entry title, location, start and end dates, photos/videos, and text story.  
  * Tap → open Entry Detail Page.  
* Add Entry Button (“+ Add Entry”)  
  * Opens Add Entry Page.  
* Edit / Delete Chapter Buttons

---

**📝 3\. Entry Detail Page**

Purpose: Display one life event (entry).  
Key UI Elements:

* Title & Date Range  
* Photo/Video Carousel  
* Location Name / Mini Map   
* Story Text Block  
* Edit / Delete Entry Buttons

---

**➕ 4\. Add/Edit Chapter Page**

Purpose: Create or edit a Chapter.  
Form Fields:

* Title (text field)  
* Start Date, End Date (date picker)  
* Location (search or map pin selector)  
* Description (multi-line text field)  
* Save / Cancel buttons (navigation bar).

---

**➕ 5\. Add/Edit Entry Page**

Purpose: Add or modify an Entry inside a Chapter.  
Form Fields:

* Title (text field)  
* Date (auto or select)  
* Location (map pin selector)  
* Media Picker (up to 5 photos or 1 video)  
* Story text (multi-line)  
* Save / Cancel buttons.

---

**✅ Prototype Scope Summary**

* No authentication, sync, or export features.  
* Local storage only (Core Data / SQLite).  
* Core focus: intuitive timeline \+ map interaction.

---

