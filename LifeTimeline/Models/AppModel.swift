//
//  AppModel.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import Foundation
import Observation

@Observable
class AppModel {
    var chapters: [Chapter]
    var selectedChapterId: UUID?
    
    init(chapters: [Chapter] = []) {
        self.chapters = chapters.sorted { $0.startDate < $1.startDate }
    }
    
    var selectedChapter: Chapter? {
        guard let id = selectedChapterId else { return nil }
        return chapters.first { $0.id == id }
    }
    
    // MARK: - Chapter Management
    
    func addChapter(_ chapter: Chapter) {
        chapters.append(chapter)
        chapters.sort { $0.startDate < $1.startDate }
    }
    
    func updateChapter(_ chapter: Chapter) {
        if let index = chapters.firstIndex(where: { $0.id == chapter.id }) {
            chapters[index] = chapter
            chapters.sort { $0.startDate < $1.startDate }
        }
    }
    
    func deleteChapter(_ chapter: Chapter) {
        chapters.removeAll { $0.id == chapter.id }
        if selectedChapterId == chapter.id {
            selectedChapterId = nil
        }
    }
    
    // MARK: - Entry Management
    
    func addEntry(_ entry: Entry, to chapter: Chapter) {
        if let index = chapters.firstIndex(where: { $0.id == chapter.id }) {
            chapters[index].entries.append(entry)
            chapters[index].entries.sort { $0.date < $1.date }
        }
    }
    
    func updateEntry(_ entry: Entry, in chapter: Chapter) {
        if let chapterIndex = chapters.firstIndex(where: { $0.id == chapter.id }),
           let entryIndex = chapters[chapterIndex].entries.firstIndex(where: { $0.id == entry.id }) {
            chapters[chapterIndex].entries[entryIndex] = entry
            chapters[chapterIndex].entries.sort { $0.date < $1.date }
        }
    }
    
    func deleteEntry(_ entry: Entry, from chapter: Chapter) {
        if let chapterIndex = chapters.firstIndex(where: { $0.id == chapter.id }) {
            chapters[chapterIndex].entries.removeAll { $0.id == entry.id }
        }
    }
}

