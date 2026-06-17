//
//  GoldCardView.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import SwiftUI

struct GoldCardView: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "crown.fill")
                .font(.system(size: 13))
                .foregroundStyle(Color(white: 0.3))
                .frame(width: 30, height: 30)
                .background(Color(.systemGray3), in: Circle())

            VStack(alignment: .leading, spacing: 1) {
                Text("Gold is not active on this device")
                    .font(.footnote).bold()
                    .foregroundStyle(.black)
                Text("Benefits are valid on up to 2 devices")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text("know more >")
                .font(.caption2).bold()
                .foregroundStyle(Color.zAccentRed)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(Color.zGoldCard)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }
}

#Preview {
    GoldCardView()
}
