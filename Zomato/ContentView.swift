//
//  ContentView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

enum AppTab: Hashable {
    case home, under250, dining
}

struct ContentView: View {
    @State private var selection: AppTab = .home
    @State private var isHealthyMode = false
    @State private var locationManager = LocationManager()

    var body: some View {
        ZStack {
            TabView(selection: $selection) {
                Tab("Home", systemImage: "house.fill", value: AppTab.home) {
                    HomeScreen(locationText: locationManager.addressText)
                        .toolbar(.hidden, for: .tabBar)
                }
                Tab("Under ₹250", systemImage: "menucard", value: AppTab.under250) {
                    Text("Under ₹250")
                        .toolbar(.hidden, for: .tabBar)
                }
                Tab("Dining", systemImage: "fork.knife", value: AppTab.dining) {
                    Text("Dining")
                        .toolbar(.hidden, for: .tabBar)
                }
            }

            if isHealthyMode {
                HealthyScreen(locationText: locationManager.addressText)
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing),
                        removal: .move(edge: .trailing)
                    ))
                    .zIndex(1)
            }
        }
        .background(Color.white)
        .safeAreaInset(edge: .bottom) {
            ZTabBar(selection: $selection, isHealthyMode: $isHealthyMode)
        }
        .onAppear { locationManager.requestPermission() }
    }
}

struct HomeScreen: View {
    var locationText: String

    private let restaurants = [
        Restaurant(name: "Behrouz Biryani", cuisine: "Biryani, Mughlai, North Indian",
                   rating: 3.9, deliveryTime: 35, deliveryFee: "₹39",
                   imageName: "BehrouzBiryani", hasOffer: true, offerText: "Items starting at ₹99"),
        Restaurant(name: "Oven Story Pizza", cuisine: "Pizza, Italian, Fast Food",
                   rating: 4.3, deliveryTime: 28, deliveryFee: "₹29",
                   imageName: "OvenStoryPizza", hasOffer: true, offerText: "40% OFF select items"),
        Restaurant(name: "India Sweet House", cuisine: "Sweets, Desserts, Snacks",
                   rating: 4.0, deliveryTime: 22, deliveryFee: "Free",
                   imageName: "IndiaSweetHouse", hasOffer: true, offerText: "₹100 OFF above ₹199"),
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                VStack(spacing: 0) {
                    HomeHeaderView(locationText: locationText)
                    PromoBannerView()
                }
                VStack(spacing: 18) {
                    GoldCardView()
                    FoodCategoryView()
                    FilterChipsView()
                    RecommendedSection(restaurants: restaurants)
                }
                .padding(.top, 18)
            }
        }
        .ignoresSafeArea(edges: .top)
    }
}

#Preview {
    ContentView()
}
