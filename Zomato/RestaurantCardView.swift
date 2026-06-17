//
//  RestaurantCardView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct Restaurant: Identifiable {
    let id = UUID()
    let name: String
    let cuisine: String
    let rating: Double
    let deliveryTime: Int  // in minutes
    let deliveryFee: String
    let imageName: String
    let hasOffer: Bool
    let offerText: String
}

struct RestaurantCardView: View {
    let restaurant: Restaurant
    var width: CGFloat = 190          // fixed width → uniform cards & gaps

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Restaurant image with offer banner + rating badge overlaid
            ZStack(alignment: .topLeading) {
                Image(restaurant.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: width, height: 140)   // fixed size → uniform for all
                    .clipped()

                // Darkening gradient (top for offer text, bottom for rating)
                LinearGradient(
                    stops: [
                        .init(color: .black.opacity(0.55), location: 0.0),
                        .init(color: .clear,               location: 0.30),
                        .init(color: .clear,               location: 0.65),
                        .init(color: .black.opacity(0.55), location: 1.0)
                    ],
                    startPoint: .top, endPoint: .bottom
                )
                VStack(alignment: .leading) {
                    if restaurant.hasOffer {
                        Text(restaurant.offerText)
                            .font(.subheadline).bold()
                            .foregroundStyle(.white)
                            .shadow(radius: 2)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }
                    Spacer()
                    HStack(spacing: 3) {
                        Text(String(format: "%.1f", restaurant.rating)).bold()
                        Image(systemName: "star.fill").font(.system(size: 8))
                    }
                    .font(.caption)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6).padding(.vertical, 3)
                    .background(Color.zRatingGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                }
                .padding(10)
                .frame(width: width, height: 140, alignment: .topLeading)
            }
            .frame(width: width, height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            // Info below the image
            VStack(alignment: .leading, spacing: 3) {
                Text(restaurant.name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                Text(restaurant.cuisine)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Text("\(restaurant.deliveryTime) mins • \(restaurant.deliveryFee)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(width: width, alignment: .leading)
        }
        .frame(width: width)
    }
}

#Preview {
    RestaurantCardView(restaurant:
        Restaurant(name: "Behrouz Biryani", cuisine: "Biryani, Mughlai, North Indian",
                   rating: 3.9, deliveryTime: 35, deliveryFee: "₹39",
                   imageName: "BehrouzBiryani", hasOffer: true, offerText: "Items starting at ₹99")
    )
    .frame(width: 190)
    .padding()
}


