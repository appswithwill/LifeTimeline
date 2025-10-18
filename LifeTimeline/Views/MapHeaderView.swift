//
//  MapHeaderView.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI
import MapKit

struct MapHeaderView: View {
    let chapters: [Chapter]
    let selectedChapterId: UUID?
    
    @State private var position: MapCameraPosition = .automatic
    
    var body: some View {
        Map(position: $position) {
            ForEach(chapters) { chapter in
                Annotation(chapter.title, coordinate: chapter.coordinate) {
                    ZStack {
                        Circle()
                            .fill(chapter.id == selectedChapterId ? .blue : .red)
                            .frame(width: 30, height: 30)
                        
                        Image(systemName: "mappin.circle.fill")
                            .foregroundStyle(.white)
                            .font(.caption)
                    }
                }
            }
        }
        .mapStyle(.standard(elevation: .realistic))
        .frame(height: 250)
        .onChange(of: selectedChapterId) { _, newValue in
            updateMapPosition(for: newValue)
        }
        .onAppear {
            updateMapPosition(for: selectedChapterId)
        }
    }
    
    private func updateMapPosition(for chapterId: UUID?) {
        guard let chapterId = chapterId,
              let chapter = chapters.first(where: { $0.id == chapterId }) else {
            // Show all chapters if no selection
            if !chapters.isEmpty {
                position = .automatic
            }
            return
        }
        
        // Focus on selected chapter with animation
        withAnimation(.easeInOut(duration: 0.5)) {
            position = .region(MKCoordinateRegion(
                center: chapter.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
            ))
        }
    }
}

#Preview {
    MapHeaderView(
        chapters: MockData.chapters,
        selectedChapterId: MockData.chapters.first?.id
    )
}

