//
//  ChapterDetailView.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI
import MapKit

struct ChapterDetailView: View {
    @Environment(AppModel.self) private var appModel
    @Environment(\.dismiss) private var dismiss
    
    let chapter: Chapter
    
    @State private var showAddEntry = false
    @State private var showEditChapter = false
    @State private var showDeleteAlert = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(chapter.title)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundStyle(.red)
                                Text(chapter.location)
                                    .font(.title3)
                            }
                            
                            Text(Date.monthRangeFormat(start: chapter.startDate, end: chapter.endDate))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                    }
                    
                    if !chapter.description.isEmpty {
                        Text(chapter.description)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .padding(.top, 4)
                    }
                    
                    // Stats
                    HStack(spacing: 20) {
                        StatView(
                            icon: "calendar",
                            value: "\(chapter.entries.count)",
                            label: "Entries"
                        )
                        
                        StatView(
                            icon: "photo",
                            value: "\(chapter.entries.flatMap { $0.photoNames }.count)",
                            label: "Photos"
                        )
                        
                        let duration = Calendar.current.dateComponents([.year], from: chapter.startDate, to: chapter.endDate).year ?? 0
                        StatView(
                            icon: "clock",
                            value: "\(duration)",
                            label: "Years"
                        )
                    }
                    .padding(.top, 8)
                }
                .padding()
                .background(.background)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.05), radius: 5)
                
                // Entries Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Entries")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button {
                            showAddEntry = true
                        } label: {
                            Label("Add Entry", systemImage: "plus.circle.fill")
                                .font(.subheadline)
                        }
                    }
                    
                    if chapter.entries.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "calendar.badge.plus")
                                .font(.system(size: 48))
                                .foregroundStyle(.secondary)
                            Text("No entries yet")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                            Text("Tap the + button to add your first memory")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                    } else {
                        ForEach(chapter.entries) { entry in
                            NavigationLink(value: entry) {
                                EntryRowView(entry: entry)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        showEditChapter = true
                    } label: {
                        Label("Edit Chapter", systemImage: "pencil")
                    }
                    
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Label("Delete Chapter", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showAddEntry) {
            AddEntrySheet(chapter: chapter)
        }
        .sheet(isPresented: $showEditChapter) {
            AddChapterSheet(editingChapter: chapter)
        }
        .alert("Delete Chapter?", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                appModel.deleteChapter(chapter)
                dismiss()
            }
        } message: {
            Text("This will permanently delete '\(chapter.title)' and all its entries.")
        }
        .navigationDestination(for: Entry.self) { entry in
            EntryDetailView(chapter: chapter, entry: entry)
        }
    }
}

struct StatView: View {
    let icon: String
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.blue)
            Text(value)
                .font(.headline)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct EntryRowView: View {
    let entry: Entry
    
    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail
            if let firstPhoto = entry.photoNames.first {
                Image(systemName: firstPhoto)
                    .font(.title)
                    .frame(width: 60, height: 60)
                    .background(.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                
                Text(entry.location)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(entry.date.mediumFormat)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 3)
    }
}

#Preview {
    NavigationStack {
        ChapterDetailView(chapter: MockData.chapters[0])
            .environment(AppModel.mock)
    }
}

