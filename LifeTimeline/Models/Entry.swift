//
//  Entry.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import Foundation
import CoreLocation

struct Entry: Identifiable, Hashable {
    let id: UUID
    var title: String
    var date: Date
    var location: String
    var coordinate: CLLocationCoordinate2D
    var photoNames: [String] // Names of SF Symbols or image assets for mock data
    var story: String
    
    init(
        id: UUID = UUID(),
        title: String,
        date: Date,
        location: String,
        coordinate: CLLocationCoordinate2D,
        photoNames: [String] = [],
        story: String = ""
    ) {
        self.id = id
        self.title = title
        self.date = date
        self.location = location
        self.coordinate = coordinate
        self.photoNames = photoNames
        self.story = story
    }
}

