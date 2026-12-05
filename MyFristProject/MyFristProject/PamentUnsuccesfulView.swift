//
//  PamentUnsuccesfulView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 26/10/26.
//

import SwiftUI

struct PamentUnsuccesfulView: View {
    var body: some View {
        VStack{
            Image("wfLogo")
                .padding(.bottom,40)
            VStack{
                Text("!")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                   
                    .frame(width:50,height: 50)
                    .background(Circle().fill(Color.red))
                
                Text("Pament Unsuccesful")
                    .font(.title2)
                    .bold()
                    .padding()
                Text("your Pament could't be process at\n this time")
                HStack{
                    //image lagani hai
                    Text("If any mony was deducted, nIt will be\n refund within 7 bussiness days")
                        .font(.subheadline)
                }
                Button(action:{}){
                    Text("Try Again")
                        .foregroundStyle(.black)
                        
                }
                .frame(width: 250,height: 50)
                
                .background(.yellow)
                .cornerRadius(24)
                .padding()
                
                Button(action:{}){
                    Text("Go Back")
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
            .frame(width: 315,height: 447)
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color.gray .opacity(0.5))
            )
            HStack{
                Image(systemName: "checkmark.shield")
                    .font(.largeTitle)
                    .padding(.horizontal)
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
            .padding(.top,40)
        }
    }
}

#Preview {
    PamentUnsuccesfulView()
}
