//
//  Refer&EarnView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 12/11/26.
//

import SwiftUI

struct Refer_EarnView: View {
    var body: some View {
        VStack{
            HStack{
                Button(action:{}){
                    Image(systemName: "chevron.left")
                        .font(.title)
                        .foregroundColor(.black)
                }
                Spacer()
                Text("Rating")
                    .font(.title)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            Divider()
                .overlay(.black)
                .padding(.horizontal)
                .padding(.bottom,20)
            ZStack{
                
                    LinearGradient(colors:[.yellow,.white],startPoint: .bottomLeading,endPoint: .topTrailing)
                        .frame(maxWidth: .infinity)
                        .frame(height: 220)
                HStack{
                    VStack{
                        Text("1 Friend =")
                            .font(.title3)
                            .bold()
                        Text("15 Coins")
                            .font(.title2)
                            .bold()
                    }
                    .padding(.horizontal,50)
                    Spacer()
                        
                        Image("coins")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200,height: 110)
                        .padding(.bottom,-150)
                        .padding(.trailing,50)
                    Spacer()
                }
                }
            .padding(-27)
            VStack{
                Text("Get 15 coins when your friend makes \ntheir frist audio aur video call!")
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .background(.black)
            Button{
                
            }label: {
                HStack{
                    Text("sidd9934")
                        .font(.title2)
                        .foregroundColor(.black)
                    Image("copy")
                }
                .frame(width:160,height: 40)
                .background(.yellow.opacity(0.6))
                .cornerRadius(24)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(style: StrokeStyle(lineWidth: 2,dash: [3]))
                        .foregroundColor(.yellow)
                )
                .padding()
            }
            HStack{
                Button(action: {}){
                  Text("invite via whatsapp")
                        .foregroundColor(.white)
                    Image("whatsapp")
                }
                .frame(width: 180,height: 36)
                .background(.green)
                .cornerRadius(24)
                Button(action: {}){
                  Text("Other sharing option")
                        .font(.subheadline)
                        .foregroundColor(.black)
                    Image("share")
                }
                .frame(width: 180,height: 36)
                .background(.yellow)
                .cornerRadius(24)
                
            }
            Divider()
                .overlay(.black)
                .padding()
            HStack{
                Text("Friends Joined")
                    .font(.title2)
                    .bold()
                Spacer()
                    
            }
            .padding(.horizontal)
            ScrollView{
                ForEach(1..<10){ friends in
                    HStack(spacing:20){
                        Image("CallBoy")
                            .padding(.leading)
                        Text("Vivek Mishra")
                        
                        Spacer()
                        
                    }
                    
                    .frame(width: 350,height: 80)
                    .background(.yellow.opacity(0.3))
                    .cornerRadius(12)
                }
            }
        }
    }
}

#Preview {
    Refer_EarnView()
}
