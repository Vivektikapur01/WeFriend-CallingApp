//
//  UPIItemView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct UPIItemView: View {
    var body: some View {
        VStack{
            HStack(spacing: 20){
                Button(action:{}){
                    Image("UPI")
                    Text("ID: asd@qwe123")
                        .font(.title3)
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
        }
    }
}

#Preview {
    UPIItemView()
}
