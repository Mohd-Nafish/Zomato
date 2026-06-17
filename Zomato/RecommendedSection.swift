//
//  RecommendedSection.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct RecommendedSection: View {
    let restaurants: [Restaurant]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("RECOMMENDED FOR YOU")
                .font(.subheadline).bold()
                .tracking(1)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(restaurants) { restaurant in
                        RestaurantCardView(restaurant: restaurant, width: 190)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    RecommendedSection(restaurants: [
        Restaurant(name: "Behrouz Biryani", cuisine: "Biryani, Mughlai, North Indian",
                   rating: 3.9, deliveryTime: 35, deliveryFee: "₹39",
                   imageName: "BehrouzBiryani", hasOffer: true, offerText: "Items starting at ₹99"),
        Restaurant(name: "Oven Story Pizza", cuisine: "Pizza, Italian, Fast Food",
                   rating: 4.3, deliveryTime: 28, deliveryFee: "₹29",
                   imageName: "OvenStoryPizza", hasOffer: true, offerText: "40% OFF select items"),
        Restaurant(name: "India Sweet House", cuisine: "Sweets, Desserts, Snacks",
                   rating: 4.0, deliveryTime: 22, deliveryFee: "Free",
                   imageName: "IndiaSweetHouse", hasOffer: true, offerText: "₹100 OFF above ₹199"),
    ])
}
