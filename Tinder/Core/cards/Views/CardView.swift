//
//  CardView.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct CardView: View {
    
    @State private var xOffset: CGFloat = 0
    @State private var degrees: Double = 0
    @State private var currentImageIndex = 0
    
    @State private var mockImages = ["example","example1","example2","example3","example4"]
    
    var body: some View {
        ZStack(alignment: .bottom){
            ZStack(alignment: .top){
                Image(mockImages[currentImageIndex])
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: SizeConstants.cardWidth, maxHeight: SizeConstants.cardHeight)
                    .overlay{
                        ImageScrollingOverlay(currentImageIndex: $currentImageIndex, imageIndex: mockImages.count)
                    }
                CardImageIndicatorView(currentImageIndex: currentImageIndex, imagIndex: mockImages.count)
                SwipeActionIndicatorView(xoffset: $xOffset)
            }
            
            
            
                UserInfoView()
                .padding(.horizontal)
            
            
        }.frame(maxWidth: SizeConstants.cardWidth, maxHeight: SizeConstants.cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .offset(x: xOffset)
        .rotationEffect(.degrees(degrees))
        .animation(.snappy, value: xOffset)
        .gesture(
            DragGesture()
                .onChanged(onDragchanged)
                .onEnded(onDragged)
        )
        }
    }

private extension CardView{
    
    func center(){
        xOffset = 0
        degrees = 0
    }
    
    func rightSwipe(){
        xOffset = 500
        degrees = 12
    }
    
    func leftSwipe(){
        xOffset = -500
        degrees = -12
    }
}


private extension CardView{
    func onDragchanged(_ value:DragGesture.Value){
        xOffset = value.translation.width
        degrees = Double(value.translation.width/25)
    }
    func onDragged(_ value:DragGesture.Value){
        let width = value.translation.width
        
        if abs(width) <= abs(SizeConstants.screenCutoff){
           center()
            return
        }
        
        if width >= SizeConstants.screenCutoff{
            rightSwipe()
        }else{
            leftSwipe()
        }
    }
}


#Preview {
    CardView()
}
