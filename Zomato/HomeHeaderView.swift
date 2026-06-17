//
//  HomeHeaderView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

// HomeHeaderView.swift
struct HomeHeaderView: View {
    var locationText: String   // "BTM, India"
    @State private var vegOnly = false

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Image(systemName: "location.fill").font(.subheadline)
                        Text("Bommanahalli").font(.title3).bold()
                        Image(systemName: "chevron.down").font(.caption)
                    }
                    Text(locationText)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                Spacer()
                // The 3 top-right pills/avatars
                HStack(spacing: 8) {
                    Text("district")
                        .font(.caption2).bold().foregroundStyle(.white)
                        .padding(.horizontal, 10).padding(.vertical, 6)
                        .background(Color.purple).clipShape(Capsule())
                    Circle().fill(.white.opacity(0.15))
                        .frame(width: 32, height: 32)
                        .overlay(Image(systemName: "bag").font(.caption).foregroundStyle(.white))
                    Circle().fill(Color.blue)
                        .frame(width: 32, height: 32)
                        .overlay(Text("Y").font(.subheadline).bold().foregroundStyle(.white))
                }
            }
            .foregroundStyle(.white)

            // Search bar + VEG toggle
            HStack(spacing: 12) {
                HStack {
                    Image(systemName: "magnifyingglass").foregroundStyle(.white.opacity(0.7))
                    Text("Search \"shake\"").foregroundStyle(.white.opacity(0.7))
                    Spacer()
                    Image(systemName: "mic.fill").foregroundStyle(Color.zAccentRed)
                }
                .padding(12)
                .background(.white.opacity(0.12))
                .clipShape(Capsule())
                .overlay(Capsule().stroke(.white.opacity(0.2), lineWidth: 1))

                VStack(spacing: 2) {
                    Text("VEG").font(.caption2).bold().foregroundStyle(.white)
                    Toggle("", isOn: $vegOnly).labelsHidden()
                        .toggleStyle(SwitchToggleStyle(tint: .green))
                        .scaleEffect(0.7)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top, 50)
        .padding(.bottom, 16)
        .background(
            LinearGradient(colors: [.zHeaderTop, .zHeaderBottom],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea(edges: .top)
        )
    }
}

extension Color {
    static let zHeaderTop    = Color(red: 0.09, green: 0.20, blue: 0.27) // #173447
    static let zHeaderBottom = Color(red: 0.13, green: 0.31, blue: 0.36) // #214F5C
    static let zRatingGreen  = Color(red: 0.13, green: 0.55, blue: 0.13)
    static let zGoldCard     = Color(red: 0.96, green: 0.93, blue: 0.86)
    static let zAccentRed    = Color(red: 0.90, green: 0.20, blue: 0.25)
}

#Preview {
    HomeHeaderView(locationText: "Bangalore, Karnataka")
}
