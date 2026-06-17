//
//  HealthyScreen.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 17/06/26.
//

import SwiftUI

struct HealthyScreen: View {
    var locationText: String

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                HomeHeaderView(locationText: locationText)
                PromoBannerView()
            }
        }
        .background(Color.white)
        .ignoresSafeArea(edges: .top)
    }
}
