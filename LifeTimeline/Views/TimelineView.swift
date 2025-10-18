//
//  TimelineView.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI

struct TimelineView: View {
    @Environment(AppModel.self) private var appModel
    @State private var showAddChapter = false
    @State private var scrollPosition: UUID?
    
    var body: some View {
        @Bindable var model = appModel
        
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                VStack(spacing: 0) {
                    // Fixed Map Header
                    MapHeaderView(
                        chapters: appModel.chapters,
                        selectedChapterId: appModel.selectedChapterId
                    )
                    
                    // Scrollable Timeline
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(appModel.chapters) { chapter in
                                NavigationLink(value: chapter) {
                                    ChapterCardView(chapter: chapter)
                                        .id(chapter.id)
                                }
                                .buttonStyle(.plain)
                                .onAppear {
                                    // Update selected chapter when card appears in viewport
                                    model.selectedChapterId = chapter.id
                                }
                            }
                        }
                        .padding()
                        .scrollTargetLayout()
                    }
                    .scrollPosition(id: $scrollPosition)
                }
                
                // Floating Action Buttons
                VStack(spacing: 12) {
                    // Playback button (stub)
                    Button {
                        // Playback action - stub for MVP
                    } label: {
                        Image(systemName: "play.fill")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .frame(width: 56, height: 56)
                            .background(.blue)
                            .clipShape(Circle())
                            .shadow(radius: 4)
                    }
                    
                    // Add Chapter button
                    Button {
                        showAddChapter = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .frame(width: 56, height: 56)
                            .background(.green)
                            .clipShape(Circle())
                            .shadow(radius: 4)
                    }
                }
                .padding()
            }
            .navigationTitle("Life Timeline")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    HStack {
                        Text("\(appModel.chapters.count) chapters")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .sheet(isPresented: $showAddChapter) {
                AddChapterSheet()
            }
            .navigationDestination(for: Chapter.self) { chapter in
                ChapterDetailView(chapter: chapter)
            }
        }
    }
}

#Preview {
    TimelineView()
        .environment(AppModel.mock)
}

