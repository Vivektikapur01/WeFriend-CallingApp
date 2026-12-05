//
//  AudioCallView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 31/10/26.
//

import SwiftUI

struct AudioCallView: View {
    var body: some View {
        VStack{
            HStack{
                Button(action:{}){
                    Image(systemName: "chevron.left")
                        .font(.title)
                        .foregroundColor(.black)
                        .bold()
                }
                Spacer()
                Text("Audio Call")
                    .font(.title)
                    .bold()
                Spacer()
            }
            .padding(.horizontal)
            .padding(.bottom,20)
           Divider()
                .overlay(.black)
                .padding(.horizontal)
                .padding(.bottom,50)
//            Image("GirlWithLoket")
//                .overlay(RoundedRectangle(cornerRadius: 100)
//                    .stroke(.gray)
//                    .frame(width:160,height: 160)
//            )
//                .overlay(RoundedRectangle(cornerRadius: 100)
//                    .stroke(.gray)
//                    .frame(width:185,height: 185)
//            )
//                .overlay(RoundedRectangle(cornerRadius: 100)
//                    .stroke(.gray)
//                    .frame(width:210,height: 210)
//            )
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 85,height: 85)
                .foregroundStyle(.orange)
                .padding(.top,30)
            Text("Connecting...")
                .font(.title3)
                .bold()
                .padding()
                .padding(.bottom,45)
            Image(systemName: "chevron.up")
                .font(.title)
                .bold()
                .padding()
            Image(systemName: "chevron.up")
                .font(.title)
            Image(systemName: "phone.fill")
                .font(.title)
                .padding()
            Image("CallBoy")
                .resizable()
                .scaledToFit()
                    .frame(width: 85,height: 85)
                    .padding(.top,45)
            Text("You")
                .font(.title)
                .bold()
                .padding(.bottom,50)
            
        }
    }
}

#Preview {
    AudioCallView()
}
