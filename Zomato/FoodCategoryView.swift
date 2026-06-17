//
//  FoodCategoryView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct FoodCategory: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
}

struct FoodCategoryView: View {
    @State private var selected = "All"
    let categories = ["All", "Burger", "Pizza", "Ice Cream", "Biryani"]

    private let itemSize: CGFloat = 64   // one size for everything

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 20) {
                // Badge image — same height as the food items
                Image("Mealunder250")
                    .resizable()
                    .scaledToFit()
                    .frame(width: itemSize * 1.4, height: itemSize * 1.4)   // ~100 if itemSize is 72

                ForEach(categories, id: \.self) { cat in
                    VStack(spacing: 6) {
                        Image(cat == "Ice Cream" ? "icecream" : cat)
                            .resizable()
                            .scaledToFit()                       // ← fit, consistent
                            .frame(width: itemSize, height: itemSize)
                        Text(cat)
                            .font(.subheadline)
                            .foregroundStyle(selected == cat ? .primary : .secondary)
                            .bold(selected == cat)
                        Rectangle()
                            .fill(selected == cat ? Color.zAccentRed : .clear)
                            .frame(width: 28, height: 2)
                    }
                    .onTapGesture { selected = cat }
                }
            }
            .padding(.horizontal)
        }
    }
}
#Preview {
    FoodCategoryView()
}
