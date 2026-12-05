//
//  PaymentSuccessFullView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 28/10/26.
//

import SwiftUI

struct PaymentSuccesFullView: View {
    var body: some View {
        VStack{
            Image("wfLogo")
                .padding(.bottom,60)
            VStack{
                ZStack{
                    Circle()
                        .fill(Color.green.opacity(0.2))
                        .frame(width:90,height: 90)
                    Circle()
                        .fill(Color.green)
                        .frame(width:55,height: 55)
                    
                Image(systemName: "checkmark")
            }
                    .font(.system(size: 35, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 30,height: 30)
                    .padding(.bottom,40)
                Text("Pament Succesful")
                    .font(.title)
                    .bold()
                    .padding()
           Text("100 coins credited")
                    .font(.title3)
                    .bold()
                .padding(.top,1)
                Button(action:{}){
                    Text("Okay")
                        .foregroundStyle(.black)
                        
                }
                .frame(width: 250,height: 50)
                
                .background(.yellow)
                .cornerRadius(24)
                .padding()
                
                Button(action:{}){
                    Text("History")
                        .foregroundStyle(.yellow )
                        .bold()
                        
                }
                
                .frame(width: 250,height: 50)
                
                
               // .background(.yellow)
                .cornerRadius(24)
                .overlay(
                    RoundedRectangle(cornerRadius:  24)
                        .stroke(Color .yellow .opacity(0.5),lineWidth: 2)
                )
               
                
                    
            }
            .frame(width: 315,height: 410)
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color.gray .opacity(0.5))
            )
            HStack{
                Image(systemName: "checkmark.shield")
                    .font(.largeTitle)
                    .padding(.leading)
                Text("secure\npaments")
                    .font(.title3)
                    
                Image(systemName:"ellipsis.bubble") //"bubble.left.and.bubble.right")
                Text("24 x 7\nsupport")
                    .font(.title3)
                Image(systemName: "lock.fill")
                    .font(.title2)
                Text("Verifide Gateway")
                    .font(.title3)
                Spacer()
                    
            }
            .padding(.top,60)
        }
    }
}

#Preview {
    PaymentSuccesFullView()
}
