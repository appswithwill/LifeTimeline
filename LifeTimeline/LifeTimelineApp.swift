//
//  LifeTimelineApp.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI

@main
struct LifeTimelineApp: App {
    @State private var appModel = AppModel.mock
    
    var body: some Scene {
        WindowGroup {
            TimelineView()
                .environment(appModel)
        }
    }
}
