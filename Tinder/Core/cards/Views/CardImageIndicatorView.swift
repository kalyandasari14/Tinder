//
//  CardImageIndicatorView.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct CardImageIndicatorView: View {
    let currentImageIndex: Int
    let imagIndex: Int
    
    private var capsuleWidth: CGFloat {
            let totalPadding: CGFloat = 16 // horizontal padding on both sides
            let spacing: CGFloat = CGFloat(imagIndex - 1) * 4 // gap between capsules
            return (SizeConstants.cardWidth - totalPadding - spacing) / CGFloat(imagIndex)
        }
    var body: some View {
        HStack {
            ForEach(0..<imagIndex, id: \.self){index in
                Capsule()
                    .frame(width: capsuleWidth,height: 4)
                    .overlay(currentImageIndex == index ? .white : .gray)
                    .padding(.top,8)
            }
        }
    }
}

#Preview {
    CardImageIndicatorView(currentImageIndex: 2, imagIndex: 5)
}
