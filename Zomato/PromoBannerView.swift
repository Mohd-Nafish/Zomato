//
//  PromoBannerView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct PromoBannerView: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("INTRODUCING")
                .font(.caption).bold()
                .tracking(2)
                .foregroundStyle(.green)

            Text("HEALTHY\nSUBSCRIPTIONS")
                .font(.system(size: 30, weight: .heavy, design: .rounded))
                .italic()
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)

            Button {
            } label: {
                HStack(spacing: 6) {
                    Text("Check it out").bold()
                    Image(systemName: "chevron.right").font(.caption).bold()
                }
                .font(.subheadline)
                .foregroundStyle(.black)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(.green)
                .clipShape(Capsule())
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
        .padding(.bottom, 28)
        .background(
            LinearGradient(colors: [.zHeaderBottom, .zHeaderTop],
                           startPoint: .top, endPoint: .bottom)
        )
    }
}

#Preview {
    PromoBannerView()
}
