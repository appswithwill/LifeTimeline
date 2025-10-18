//
//  Chapter.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import Foundation
import CoreLocation

struct Chapter: Identifiable, Hashable {
    let id: UUID
    var title: String
    var location: String
    var coordinate: CLLocationCoordinate2D
    var startDate: Date
    var endDate: Date
    var description: String
    var entries: [Entry]
    
    init(
        id: UUID = UUID(),
        title: String,
        location: String,
        coordinate: CLLocationCoordinate2D,
        startDate: Date,
        endDate: Date,
        description: String = "",
        entries: [Entry] = []
    ) {
        self.id = id
        self.title = title
        self.location = location
        self.coordinate = coordinate
        self.startDate = startDate
        self.endDate = endDate
        self.description = description
        self.entries = entries
    }
    
    // Helper to get photo thumbnails from entries (up to 5)
    var thumbnails: [String] {
        entries.flatMap { $0.photoNames }.prefix(5).map { String($0) }
    }
}

