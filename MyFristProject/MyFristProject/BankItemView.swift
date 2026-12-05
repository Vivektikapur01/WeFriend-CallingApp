//
//  BankView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct BankItemView: View {
    var body: some View {
        VStack{
            HStack(spacing: 0){
                Button(action:{}){
                    Image("bank")
                    VStack(alignment: .leading){
                        Text("0000000000000000")
                        Text("IFSC: SBIN001123")
                            
                    }
                    .foregroundColor(.black)
                }
                Spacer()
                Button(action:{}){
                    Image("Delete")
                }
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 85)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.yellow)
            )
            .padding(.horizontal)
        }
    }
}

#Preview {
    BankItemView()
}
