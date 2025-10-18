//
//  MockData.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import Foundation
import CoreLocation

extension AppModel {
    static var mock: AppModel {
        let model = AppModel(chapters: MockData.chapters)
        model.selectedChapterId = model.chapters.first?.id
        return model
    }
}

struct MockData {
    static let chapters: [Chapter] = [
        // Tokyo Years (2018-2022)
        Chapter(
            title: "Tokyo Years",
            location: "Tokyo, Japan",
            coordinate: CLLocationCoordinate2D(latitude: 35.6762, longitude: 139.6503),
            startDate: date(year: 2018, month: 3, day: 1),
            endDate: date(year: 2022, month: 8, day: 31),
            description: "My life in Tokyo, exploring the city and immersing in the culture.",
            entries: [
                Entry(
                    title: "First Day in Tokyo",
                    date: date(year: 2018, month: 3, day: 15),
                    location: "Shinjuku, Tokyo",
                    coordinate: CLLocationCoordinate2D(latitude: 35.6938, longitude: 139.7034),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill"],
                    story: "Arrived in Tokyo on a bright spring morning. The city was overwhelming but exciting. Everything felt new and full of possibilities."
                ),
                Entry(
                    title: "Cherry Blossom Festival",
                    date: date(year: 2019, month: 4, day: 5),
                    location: "Ueno Park, Tokyo",
                    coordinate: CLLocationCoordinate2D(latitude: 35.7148, longitude: 139.7738),
                    photoNames: ["photo.fill", "photo.fill"],
                    story: "Hanami season in Ueno Park. Spent the entire day under blooming cherry trees with friends, sharing food and stories."
                ),
                Entry(
                    title: "New Apartment",
                    date: date(year: 2020, month: 1, day: 20),
                    location: "Shibuya, Tokyo",
                    coordinate: CLLocationCoordinate2D(latitude: 35.6595, longitude: 139.7004),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill", "photo.fill"],
                    story: "Finally moved to my own apartment in Shibuya. Small but cozy. The view of the crossing from my window never gets old."
                ),
                Entry(
                    title: "Mount Fuji Hike",
                    date: date(year: 2021, month: 7, day: 10),
                    location: "Mount Fuji",
                    coordinate: CLLocationCoordinate2D(latitude: 35.3606, longitude: 138.7274),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill"],
                    story: "Climbed Mount Fuji at sunrise. One of the most challenging but rewarding experiences of my life."
                )
            ]
        ),
        
        // University Days (2011-2016)
        Chapter(
            title: "University Days",
            location: "New York, USA",
            coordinate: CLLocationCoordinate2D(latitude: 40.7128, longitude: -74.0060),
            startDate: date(year: 2011, month: 9, day: 1),
            endDate: date(year: 2016, month: 5, day: 30),
            description: "College years filled with learning, friendships, and personal growth.",
            entries: [
                Entry(
                    title: "First Day of College",
                    date: date(year: 2011, month: 9, day: 5),
                    location: "Columbia University",
                    coordinate: CLLocationCoordinate2D(latitude: 40.8075, longitude: -73.9626),
                    photoNames: ["photo.fill", "photo.fill"],
                    story: "Orientation week at Columbia. Met so many interesting people from around the world. This is where my journey truly began."
                ),
                Entry(
                    title: "Study Abroad",
                    date: date(year: 2014, month: 1, day: 15),
                    location: "Paris, France",
                    coordinate: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill"],
                    story: "Semester abroad in Paris. Lived near the Sorbonne and spent weekends exploring museums and cafes."
                ),
                Entry(
                    title: "Graduation Day",
                    date: date(year: 2016, month: 5, day: 20),
                    location: "Columbia University",
                    coordinate: CLLocationCoordinate2D(latitude: 40.8075, longitude: -73.9626),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill", "photo.fill"],
                    story: "Finally graduated! Four years of hard work paid off. Family came to celebrate this milestone with me."
                )
            ]
        ),
        
        // London Adventures (2016-2018)
        Chapter(
            title: "London Adventures",
            location: "London, UK",
            coordinate: CLLocationCoordinate2D(latitude: 51.5074, longitude: -0.1278),
            startDate: date(year: 2016, month: 9, day: 1),
            endDate: date(year: 2018, month: 2, day: 28),
            description: "Working in London and exploring Europe on weekends.",
            entries: [
                Entry(
                    title: "First Job at Tech Corp",
                    date: date(year: 2016, month: 9, day: 15),
                    location: "Shoreditch, London",
                    coordinate: CLLocationCoordinate2D(latitude: 51.5237, longitude: -0.0782),
                    photoNames: ["photo.fill", "photo.fill"],
                    story: "Started my first real job as a software developer. The office culture was amazing and I learned so much."
                ),
                Entry(
                    title: "Weekend in Amsterdam",
                    date: date(year: 2017, month: 4, day: 22),
                    location: "Amsterdam, Netherlands",
                    coordinate: CLLocationCoordinate2D(latitude: 52.3676, longitude: 4.9041),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill"],
                    story: "Quick weekend trip to Amsterdam. Biked around the canals and visited the Van Gogh Museum."
                ),
                Entry(
                    title: "New Year in Edinburgh",
                    date: date(year: 2018, month: 1, day: 1),
                    location: "Edinburgh, Scotland",
                    coordinate: CLLocationCoordinate2D(latitude: 55.9533, longitude: -3.1883),
                    photoNames: ["photo.fill", "photo.fill"],
                    story: "Celebrated Hogmanay in Edinburgh. The fireworks over the castle were spectacular."
                )
            ]
        ),
        
        // Childhood Memories (1995-2011)
        Chapter(
            title: "Childhood Memories",
            location: "Paris, France",
            coordinate: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
            startDate: date(year: 1995, month: 3, day: 15),
            endDate: date(year: 2011, month: 8, day: 31),
            description: "Growing up in Paris, surrounded by art, culture, and endless adventures.",
            entries: [
                Entry(
                    title: "First Day of School",
                    date: date(year: 2001, month: 9, day: 3),
                    location: "Paris, France",
                    coordinate: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
                    photoNames: ["photo.fill"],
                    story: "First day at elementary school. I was so nervous but excited to make new friends."
                ),
                Entry(
                    title: "Family Trip to Lyon",
                    date: date(year: 2005, month: 7, day: 14),
                    location: "Lyon, France",
                    coordinate: CLLocationCoordinate2D(latitude: 45.7640, longitude: 4.8357),
                    photoNames: ["photo.fill", "photo.fill"],
                    story: "Summer vacation with family in Lyon. We tried the best food and explored the old town."
                ),
                Entry(
                    title: "High School Graduation",
                    date: date(year: 2011, month: 6, day: 20),
                    location: "Paris, France",
                    coordinate: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
                    photoNames: ["photo.fill", "photo.fill", "photo.fill"],
                    story: "Finished high school and passed my baccalauréat. Ready for the next chapter in America."
                )
            ]
        )
    ]
    
    // Helper function to create dates
    private static func date(year: Int, month: Int, day: Int) -> Date {
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = day
        return Calendar.current.date(from: components) ?? Date()
    }
}

