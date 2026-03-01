//
//  SwipeActionIndicatorView.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct SwipeActionIndicatorView: View {
    @Binding var xoffset: CGFloat
    var body: some View {
        HStack {
            Text("LIKE")
                .font(.title)
                .fontWeight(.heavy)
                .foregroundStyle(.green)
                .overlay{
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(.green, lineWidth: 2)
                        .frame(width: 100, height: 48)
                }
                .rotationEffect(.degrees(-45))
                .opacity(Double(xoffset/SizeConstants.screenCutoff))
             Spacer()
            
            Text("NOPE")
                .font(.title)
                .fontWeight(.heavy)
                .foregroundStyle(.red)
                .overlay{
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(.red, lineWidth: 2)
                        .frame(width: 100, height: 48)
                }
                .rotationEffect(.degrees(-45))
                .opacity(Double(-xoffset/SizeConstants.screenCutoff) * 1)
        }.padding(40)
    }
}

#Preview {
    SwipeActionIndicatorView(xoffset: .constant(0))
}
