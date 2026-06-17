//
//  ModeToggleView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct ModeToggleView: View {
    @State private var selected = "Delivery"
    let modes = ["Delivery", "Dining", "Live"]

    var body: some View {
        HStack(spacing: 24) {
            ForEach(modes, id: \.self) { mode in
                VStack(spacing: 4) {
                    Text(mode)
                        .font(.subheadline).bold()
                        .foregroundStyle(selected == mode ? Color("AccentRed") : .gray)
                    Rectangle()
                        .fill(selected == mode ? Color("AccentRed") : .clear)
                        .frame(height: 2)
                }
                .onTapGesture { selected = mode }
            }
            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }
}
#Preview {
    ModeToggleView()
}
