//
//  AddChapterSheet.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI
import MapKit

struct AddChapterSheet: View {
    @Environment(AppModel.self) private var appModel
    @Environment(\.dismiss) private var dismiss
    
    let editingChapter: Chapter?
    
    @State private var title = ""
    @State private var location = ""
    @State private var coordinate = CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var description = ""
    
    @State private var locationSearch = LocationSearchCompleter()
    @State private var showLocationSearch = false
    
    init(editingChapter: Chapter? = nil) {
        self.editingChapter = editingChapter
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Chapter Details") {
                    TextField("Title", text: $title, prompt: Text("e.g., Tokyo Years"))
                    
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
                
                Section("Time Period") {
                    DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                    DatePicker("End Date", selection: $endDate, displayedComponents: .date)
                }
                
                Section("Description (Optional)") {
                    TextEditor(text: $description)
                        .frame(minHeight: 100)
                }
            }
            .navigationTitle(editingChapter == nil ? "New Chapter" : "Edit Chapter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button(editingChapter == nil ? "Create" : "Save") {
                        saveChapter()
                    }
                    .disabled(!isValid)
                }
            }
            .onAppear {
                if let chapter = editingChapter {
                    title = chapter.title
                    location = chapter.location
                    coordinate = chapter.coordinate
                    startDate = chapter.startDate
                    endDate = chapter.endDate
                    description = chapter.description
                }
            }
        }
    }
    
    private var isValid: Bool {
        !title.isEmpty && !location.isEmpty && startDate <= endDate
    }
    
    private func saveChapter() {
        let chapter = Chapter(
            id: editingChapter?.id ?? UUID(),
            title: title,
            location: location,
            coordinate: coordinate,
            startDate: startDate,
            endDate: endDate,
            description: description,
            entries: editingChapter?.entries ?? []
        )
        
        if editingChapter == nil {
            appModel.addChapter(chapter)
        } else {
            appModel.updateChapter(chapter)
        }
        
        dismiss()
    }
}

#Preview("Add Chapter") {
    AddChapterSheet()
        .environment(AppModel.mock)
}

#Preview("Edit Chapter") {
    AddChapterSheet(editingChapter: MockData.chapters[0])
        .environment(AppModel.mock)
}

