//
//  Order DetailView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 26/10/26.
//

import SwiftUI

struct Order_DetailView: View {
    @State private var isSelected = false
    var body: some View {
        VStack(alignment: .leading){
//            HStack{
//                Image(systemName: "chevron.left")
//                    .font(.title2)
//                    .bold()
//                Spacer()
//                Text("Order Details")
//                    .font(.title)
//                    .bold()
//                    Spacer()
//            }
//            .padding(.horizontal)
//            Divider()
//                .overlay(.black)
//                .padding(.horizontal)
//                .padding(.top)
//                .padding(.bottom)
            VStack{
                HStack{
                    Text("You Get")
                        .font(.title2)
                        .bold()
                    Spacer()
                    Image("Coin")
                    Text("70000")
                        .font(.title2)
                        .bold()
                }
                .padding(.horizontal)
                Divider()
                    .overlay(.black)
                    .padding(.horizontal)
                HStack{
                    Text("Total Pay")
                        .font(.title2)
                        .bold()
                    Spacer()
                    VStack{
                        Text("19999")
                            .font(.title2)
                            .bold()
                        Text("(Tax Inci.)")
                            .font(.subheadline)
                            .backgroundStyle(.gray)
                    }
                    
                }
                .padding(.horizontal)
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 113)
            .background(.white)
            .overlay{RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray.opacity(0.2),lineWidth: 1)
                    .padding(.horizontal)
            }
            Text("UPI")
                .font(.title2)
                .bold()
                .padding(.horizontal)
                .padding(.top)
            HStack{
                Image("UPILogo")
                    
                    
                HStack(spacing: 30){
                    Spacer()
                    Image("GooglePay")
                    
                    Image("PhonePay")
                    
                    Image("Paytm")
                    
                    Circle()
                    
                        .stroke(Color.yellow,lineWidth: 2)
                        .frame(width: 30,height: 30)
                    
                    
                }
            }
            
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .padding(.horizontal)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.yellow .opacity(0.8))
            )
            .padding(.horizontal)
            
            Text("Cards")
                .font(.title2)
                .bold()
                .padding(10)
            HStack(spacing: 20){
                Image("CardLogo")
                Spacer()
                Text("Debit/cridet Card")
                    .font(.subheadline)
                Circle()
                    .stroke(.yellow,lineWidth: 2)
                    .frame(width:30,height: 30)
                
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.yellow,lineWidth: 1)
                )
            .padding(.horizontal)
            
            Text("Other Methods")
                .font(.title2)
                .bold()
            .padding(10)
            HStack(spacing: 20){
                Text("Image")  ///image lagani hai
                   
                Spacer()
                Text("NetBanking/Waliets")
                
                Circle()
                    .stroke(.yellow,lineWidth: 2)
                    .frame(width:30,height: 30)
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.yellow,lineWidth: 1)
                )
            .padding(.horizontal)
            
            Button(action: {}){
                Text("Pay Now")
                    .font(.title2)
                    .foregroundStyle(.black)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(.yellow .opacity(0.2))
            .cornerRadius(24)
            .padding(.horizontal,20)
            .padding(.top,60)
        }
        
        .navigationTitle("Order Details")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    Order_DetailView()
}
