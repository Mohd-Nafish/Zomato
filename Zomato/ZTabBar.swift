//
//  ZTabBar.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct ZTabBar: View {
    @Binding var selection: AppTab
    @Binding var isHealthyMode: Bool

    @Namespace private var pillNamespace

    private let barHeight: CGFloat = 56
    private let pillWidth: CGFloat = 104
    private let healthyGreen = Color(red: 0.42, green: 0.52, blue: 0.30)
    private let spring = Animation.spring(response: 0.5, dampingFraction: 0.86)

    init(selection: Binding<AppTab>, isHealthyMode: Binding<Bool>) {
        _selection = selection
        _isHealthyMode = isHealthyMode
    }

    var body: some View {
        HStack(spacing: 8) {
            if isHealthyMode {
                modePill(leadingRounded: false) {
                    withAnimation(spring) {
                        isHealthyMode = false
                        selection = .home
                    }
                }

                Spacer(minLength: 0)
            } else {
                HStack(spacing: 2) {
                    tab(.home, icon: "house", label: "Home")
                    tab(.under250, icon: "menucard", label: "Under ₹250")
                    tab(.dining, icon: "fork.knife", label: "Dining")
                }
                .padding(.horizontal, 6)
                .frame(height: barHeight)
                .background(.white, in: .capsule)
                .shadow(color: .black.opacity(0.08), radius: 6, y: 2)
                .padding(.leading, 12)
                .transition(.opacity)

                modePill(leadingRounded: true) {
                    withAnimation(spring) {
                        isHealthyMode = true
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func modePill(leadingRounded: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            ZStack {
                pillLabel(icon: "heart", label: "Healthy Mode")
                    .opacity(isHealthyMode ? 0 : 1)
                pillLabel(icon: "house", label: "Home")
                    .opacity(isHealthyMode ? 1 : 0)
            }
            .frame(width: pillWidth, height: barHeight)
            .background {
                pillShape(leadingRounded: leadingRounded)
                    .fill(healthyGreen)
                    .matchedGeometryEffect(id: "modePill", in: pillNamespace)
            }
        }
        .buttonStyle(.plain)
        .compositingGroup()
    }

    @ViewBuilder
    private func tab(_ value: AppTab, icon: String, label: String) -> some View {
        let active = selection == value
        let content = VStack(spacing: 3) {
            Image(systemName: icon).font(.system(size: 18, weight: .light))
            Text(label).font(.caption2).bold(active)
        }
        .foregroundStyle(active ? Color.zAccentRed : Color(.darkGray))
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .contentShape(.capsule)
        .onTapGesture {
            withAnimation(.bouncy) { selection = value }
        }

        if active {
            content.glassEffect(.regular.interactive(), in: .capsule)
        } else {
            content
        }
    }

    private func pillLabel(icon: String, label: String) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon).font(.system(size: 18, weight: .light))
            Text(label)
                .font(.caption2).bold()
                .lineLimit(1)
        }
        .foregroundStyle(.white)
    }

    private func pillShape(leadingRounded: Bool) -> UnevenRoundedRectangle {
        let radius = barHeight / 2
        if leadingRounded {
            return UnevenRoundedRectangle(topLeadingRadius: radius, bottomLeadingRadius: radius)
        }
        return UnevenRoundedRectangle(bottomTrailingRadius: radius, topTrailingRadius: radius)
    }
}
