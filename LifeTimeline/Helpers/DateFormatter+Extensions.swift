//
//  DateFormatter+Extensions.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import Foundation

extension Date {
    // Format as "MMM d, yyyy" (e.g., "Jan 15, 2020")
    var mediumFormat: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: self)
    }
    
    // Format as "MMM yyyy" (e.g., "Jan 2020")
    var monthYearFormat: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        return formatter.string(from: self)
    }
    
    // Format as year only (e.g., "2020")
    var yearFormat: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy"
        return formatter.string(from: self)
    }
    
    // Format date range (e.g., "2018 - 2022")
    static func rangeFormat(start: Date, end: Date) -> String {
        return "\(start.yearFormat) - \(end.yearFormat)"
    }
    
    // Format date range with months (e.g., "Jan 2018 - Aug 2022")
    static func monthRangeFormat(start: Date, end: Date) -> String {
        return "\(start.monthYearFormat) - \(end.monthYearFormat)"
    }
}

