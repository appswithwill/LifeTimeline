//
//  ChapterCardView.swift
//  LifeTimeline
//
//  Created by William Sjahrial on 2025/10/17.
//

import SwiftUI

struct ChapterCardView: View {
    let chapter: Chapter
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(chapter.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(chapter.location)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    Text(Date.rangeFormat(start: chapter.startDate, end: chapter.endDate))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                // Active badge if needed
                if chapter.endDate > Date() {
                    Text("Active")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.blue, in: Capsule())
                }
            }
            
            // Photo thumbnails
            if !chapter.thumbnails.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(chapter.thumbnails, id: \.self) { photoName in
                            Image(systemName: photoName)
                                .font(.largeTitle)
                                .frame(width: 80, height: 80)
                                .background(.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            
            // Entry count
            HStack {
                Image(systemName: "calendar")
                    .font(.caption)
                Text("\(chapter.entries.count) entries")
                    .font(.caption)
            }
            .foregroundStyle(.secondary)
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.1), radius: 5, y: 2)
    }
}

#Preview {
    ChapterCardView(chapter: MockData.chapters[0])
        .padding()
}

