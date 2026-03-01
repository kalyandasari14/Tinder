//
//  ImageScrollingOverlay.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct ImageScrollingOverlay: View {

    
    @Binding var currentImageIndex: Int
    
    let imageIndex : Int
    
    var body: some View {
        HStack {
            Rectangle()
                .onTapGesture {
                    updateImageIndex(increment: false)
                }
            
            Rectangle()
                .onTapGesture {
                   updateImageIndex(increment: true)
                }
        }.foregroundStyle(.white.opacity(0.01))
    }
}

private extension ImageScrollingOverlay{
    func updateImageIndex(increment: Bool){
        if increment{
            guard currentImageIndex < imageIndex - 1 else{return}
            currentImageIndex += 1
        }else{
            guard currentImageIndex > 0 else{return}
            currentImageIndex -= 1
        }
    }
}

#Preview {
    ImageScrollingOverlay(currentImageIndex: .constant(1),imageIndex: 2)
}
