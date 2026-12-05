//
//  weFrndRoomView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 01/11/26.
//

import SwiftUI

struct weFrndRoomView: View {
    var body: some View {
        VStack{
            HStack{
                Button(action:{}){
                    Image(systemName: "chevron.left")
                        .font(.title)
                        .foregroundColor(.black)
                }
                Spacer()
                Text("Transaction History")
                    .font(.title)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            Divider()
                .overlay(.black)
                .padding(.horizontal)
            ZStack{
                Image("backgroundHeartImage")
                    .padding(.top, -10)
                Image("GirlWithLoket")
                
            }
            Text("Ishita")
                .font(.largeTitle)
                .bold()
                .padding(.top,-100)
            HStack{
                Text("00:00:00")
                Spacer()
                Button(action:{}){
                    Text("+")
                        .font(.title)
                        .foregroundColor(.black)
                        .overlay(
                            Circle()
                                .stroke(.black)
                   )
                }
            }
            .padding(.horizontal)
            .frame(width:150,height: 40)
            .background(.yellow)
            .cornerRadius(24)
            HStack(spacing: 10){
                HStack{
                    Image(systemName: "video.fill")
                        .font(.subheadline)
                    Text("Switch to video call")
                        .font(.subheadline)
                }
                
                .frame(width:170,height: 40)
                .background(.yellow.opacity(0.5))
                .cornerRadius(24)
                Image(systemName: "info.circle")
                    .font(.title2)
            }
            .padding(.top,20)
            Spacer()
            HStack(spacing: 40){
                ZStack{
                  Circle()
                  .fill(Color.red)
                  .frame(width: 80,height:80)
                    Image(systemName: "phone.down.fill")
                        .font(.title)
                        .foregroundColor(.white)
                }
                ZStack{
                    Circle()
                        .fill(Color.yellow.opacity(0.4))
                    Image(systemName: "mic.slash")
                        .font(.system(size:30))
                }
                .frame(width: 80,height: 80)
                ZStack{
                    Circle()
                        .fill(Color.yellow.opacity(0.4))
                    Image(systemName: "speaker.wave.3.fill")
                        .font(.system(size:30))
                }
                .frame(width: 80,height: 80)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .background(.gray.opacity(0.2))
            .ignoresSafeArea()
        }
    }
}

#Preview {
    weFrndRoomView()
}
