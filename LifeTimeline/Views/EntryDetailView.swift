//
//  EntryDetailView.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI
import MapKit

struct EntryDetailView: View {
    @Environment(AppModel.self) private var appModel
    @Environment(\.dismiss) private var dismiss
    
    let chapter: Chapter
    let entry: Entry
    
    @State private var showEditEntry = false
    @State private var showDeleteAlert = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Photo Carousel
                if !entry.photoNames.isEmpty {
                    TabView {
                        ForEach(entry.photoNames, id: \.self) { photoName in
                            Image(systemName: photoName)
                                .font(.system(size: 80))
                                .frame(maxWidth: .infinity)
                                .frame(height: 300)
                                .background(.gray.opacity(0.2))
                        }
                    }
                    .tabViewStyle(.page)
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    // Title and Date
                    VStack(alignment: .leading, spacing: 8) {
                        Text(entry.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundStyle(.blue)
                            Text(entry.date.mediumFormat)
                                .font(.subheadline)
                        }
                    }
                    
                    Divider()
                    
                    // Location Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundStyle(.red)
                            Text(entry.location)
                                .font(.headline)
                        }
                        
                        // Mini Map
                        Map(position: .constant(.region(MKCoordinateRegion(
                            center: entry.coordinate,
                            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                        )))) {
                            Annotation(entry.title, coordinate: entry.coordinate) {
                                ZStack {
                                    Circle()
                                        .fill(.red)
                                        .frame(width: 30, height: 30)
                                    Image(systemName: "mappin.circle.fill")
                                        .foregroundStyle(.white)
                                        .font(.caption)
                                }
                            }
                        }
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    // Story Section
                    if !entry.story.isEmpty {
                        Divider()
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Story")
                                .font(.headline)
                            
                            Text(entry.story)
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        showEditEntry = true
                    } label: {
                        Label("Edit Entry", systemImage: "pencil")
                    }
                    
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Label("Delete Entry", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showEditEntry) {
            AddEntrySheet(chapter: chapter, editingEntry: entry)
        }
        .alert("Delete Entry?", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                appModel.deleteEntry(entry, from: chapter)
                dismiss()
            }
        } message: {
            Text("This will permanently delete '\(entry.title)'.")
        }
    }
}

#Preview {
    NavigationStack {
        EntryDetailView(
            chapter: MockData.chapters[0],
            entry: MockData.chapters[0].entries[0]
        )
        .environment(AppModel.mock)
    }
}

