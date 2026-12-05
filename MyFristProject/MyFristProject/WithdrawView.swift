//
//  WithdrawView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct WithdrawView: View {
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                Button(action:{}){
                    Image(systemName: "chevron.left")
                        .font(.title)
                        .foregroundStyle(.black)
                    //.resizable()
                    // .scaledToFit()
                    // .frame(width: 40,height: 40)
                    
                }
                Spacer()
                Text("Withgraw")
                    .font(.title2)
                    .bold()
                Spacer()
                
            }
            .padding(.horizontal)
            Divider()
                .overlay(.black)
            
                .bold()
                .padding(.horizontal)
                .padding(.bottom,15)
            HStack{
                Text("Select a method")
                    .font(.title3)
                    .bold()
                Spacer()
                Text("Amount: 720")
                    .foregroundColor(.yellow)
            }
            .padding()
            HStack(spacing: 20){
                VStack{
                    Image("UPI")
                    Text("UPI")
                        .font(.title3)
                        .bold()
                }
                .frame(width: 170,height: 118)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.yellow)
                )
                VStack{
                    Image("bank")
                    Text("Bank Transfer")
                        .font(.title3)
                        .bold()
                }
                .frame(width: 170,height: 118)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.yellow)
                )
            }
            Text("Already linked account")
                .font(.title3)
                .bold()
                .padding(.top,30)
            
        }
        .padding()
    }
}

#Preview {
    WithdrawView()
}
