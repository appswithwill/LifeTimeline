//
//  AddEntrySheet.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI
import MapKit
import PhotosUI

struct AddEntrySheet: View {
    @Environment(AppModel.self) private var appModel
    @Environment(\.dismiss) private var dismiss
    
    let chapter: Chapter
    let editingEntry: Entry?
    
    @State private var title = ""
    @State private var date = Date()
    @State private var location = ""
    @State private var coordinate = CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
    @State private var story = ""
    @State private var selectedPhotos: [PhotosPickerItem] = []
    @State private var photoNames: [String] = []
    
    @State private var locationSearch = LocationSearchCompleter()
    @State private var showLocationSearch = false
    
    init(chapter: Chapter, editingEntry: Entry? = nil) {
        self.chapter = chapter
        self.editingEntry = editingEntry
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Entry Details") {
                    TextField("Title", text: $title, prompt: Text("e.g., First Day in Tokyo"))
                    
                    DatePicker("Date", selection: $date, displayedComponents: [.date, .hourAndMinute])
                    
                    // Location Search
                    VStack(alignment: .leading) {
                        Button {
                            showLocationSearch.toggle()
                        } label: {
                            HStack {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundStyle(.red)
                                Text(location.isEmpty ? "Search for a location..." : location)
                                    .foregroundStyle(location.isEmpty ? .secondary : .primary)
                                Spacer()
                                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        if showLocationSearch {
                            VStack(alignment: .leading, spacing: 0) {
                                TextField("Search locations", text: $locationSearch.searchQuery)
                                    .textFieldStyle(.roundedBorder)
                                    .onChange(of: locationSearch.searchQuery) {
                                        locationSearch.search()
                                    }
                                
                                if !locationSearch.suggestions.isEmpty {
                                    ForEach(locationSearch.suggestions, id: \.self) { suggestion in
                                        Button {
                                            Task {
                                                location = suggestion.title
                                                if let coord = await locationSearch.getCoordinate(for: suggestion) {
                                                    coordinate = coord
                                                }
                                                showLocationSearch = false
                                                locationSearch.searchQuery = ""
                                            }
                                        } label: {
                                            VStack(alignment: .leading) {
                                                Text(suggestion.title)
                                                    .font(.body)
                                                Text(suggestion.subtitle)
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                            .padding(.vertical, 8)
                                        }
                                        .buttonStyle(.plain)
                                        Divider()
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                
                Section("Photos (Optional)") {
                    PhotosPicker(
                        selection: $selectedPhotos,
                        maxSelectionCount: 5,
                        matching: .images
                    ) {
                        Label("Add Photos", systemImage: "photo.on.rectangle.angled")
                    }
                    
                    if !photoNames.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(photoNames, id: \.self) { photoName in
                                    Image(systemName: photoName)
                                        .font(.largeTitle)
                                        .frame(width: 80, height: 80)
                                        .background(.gray.opacity(0.2))
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                }
                            }
                        }
                        .frame(height: 90)
                    }
                    
                    Text("Note: For MVP, photo storage uses SF Symbols placeholders")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Section("Your Story (Optional)") {
                    TextEditor(text: $story)
                        .frame(minHeight: 150)
                }
            }
            .navigationTitle(editingEntry == nil ? "New Entry" : "Edit Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button(editingEntry == nil ? "Create" : "Save") {
                        saveEntry()
                    }
                    .disabled(!isValid)
                }
            }
            .onAppear {
                if let entry = editingEntry {
                    title = entry.title
                    date = entry.date
                    location = entry.location
                    coordinate = entry.coordinate
                    story = entry.story
                    photoNames = entry.photoNames
                } else {
                    // Default to chapter location and date
                    location = chapter.location
                    coordinate = chapter.coordinate
                }
            }
            .onChange(of: selectedPhotos) {
                // For MVP, just add photo.fill symbols as placeholders
                photoNames = selectedPhotos.map { _ in "photo.fill" }
            }
        }
    }
    
    private var isValid: Bool {
        !title.isEmpty && !location.isEmpty
    }
    
    private func saveEntry() {
        let entry = Entry(
            id: editingEntry?.id ?? UUID(),
            title: title,
            date: date,
            location: location,
            coordinate: coordinate,
            photoNames: photoNames,
            story: story
        )
        
        if editingEntry == nil {
            appModel.addEntry(entry, to: chapter)
        } else {
            appModel.updateEntry(entry, in: chapter)
        }
        
        dismiss()
    }
}

#Preview("Add Entry") {
    AddEntrySheet(chapter: MockData.chapters[0])
        .environment(AppModel.mock)
}

#Preview("Edit Entry") {
    AddEntrySheet(
        chapter: MockData.chapters[0],
        editingEntry: MockData.chapters[0].entries[0]
    )
    .environment(AppModel.mock)
}

