//
//  CardStackView.swift
//  Tinder
//
//  Created by kalyan on 3/1/26.
//

import SwiftUI


struct CardStackView: View {
    var body: some View {
        ZStack{
            ForEach(0..<10){card in
                CardView()
            }
        }
    }
}

#Preview {
    CardStackView()
}
