//
//  UserInfoView.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct UserInfoView: View {
    var body: some View{
        VStack(alignment: .leading) {
            HStack{
                Text("Beautiful Girl").font(.title)
                    .fontWeight(.heavy)
                
                Text("22").font(.title2).fontWeight(.semibold)
                Spacer()
                
                Button{
                    print("debug this profile")
                } label: {
                    Image(systemName: "arrow.up.circle")
                        .fontWeight(.bold)
                        .imageScale(.large)
                }
                
               
            }
            Text("Dont | Know").font(.subheadline).lineLimit(2)
            
        }.foregroundStyle(.white)
        .padding()
            .background(LinearGradient(colors: [.clear,.black], startPoint: .top , endPoint: .bottom))
    }
}
#Preview {
    UserInfoView()
}
