//
//  PaymentPandingView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 29/10/26.
//

import SwiftUI

struct PaymentPandingView: View {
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
                    .background(Circle().fill(Color.orange))
                
                Text("Pament Pending")
                    .font(.title2)
                    .bold()
                    .padding(.top)
                    .padding(.bottom,10)
                Text("your mony safe with us")
                    .padding(.bottom,20)
                HStack{
                    //image lagani hai
                    Text("If any mony was deducted, nIt will be\n refund within 7 bussiness days")
                        .font(.subheadline)
                }
                Button(action:{}){
                    Text("OK")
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
            .frame(width: 315,height: 447)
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
            .padding(.top,40)
        }
            
        
    }
}

#Preview {
    PaymentPandingView()
}
