//
//  FilterChipsView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct FilterChip: Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String?
    let hasChevron: Bool
}

struct FilterChipsView: View {
    let chips: [FilterChip] = [
        FilterChip(title: "Filters", systemImage: "slider.horizontal.3", hasChevron: true),
        FilterChip(title: "Near & Fast", systemImage: "bolt.fill", hasChevron: false),
        FilterChip(title: "No packaging charges", systemImage: nil, hasChevron: false),
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(chips) { chip in
                    HStack(spacing: 5) {
                        if let icon = chip.systemImage {
                            Image(systemName: icon)
                                .font(.caption2)
                                .foregroundStyle(chip.title == "Near & Fast" ? .green : .primary)
                        }
                        Text(chip.title)
                            .font(.caption).bold()
                            .foregroundStyle(.primary)
                        if chip.hasChevron {
                            Image(systemName: "chevron.down").font(.caption2)
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.gray.opacity(0.35), lineWidth: 1)
                    )
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    FilterChipsView()
}
