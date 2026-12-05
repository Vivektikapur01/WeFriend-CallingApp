//
//  AccountDetailView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct UPIAccDetailsView: View {
    @State private var AccountHolderName = ""
    @State private var UPIAddress = ""
    var body: some View {
        VStack{
            VStack(alignment: .leading,spacing: 20){
                Text("Account Details")
                    .font(.title3)
                    .bold()
                    .padding()
                TextField("Account Holder Name",text: $AccountHolderName)
                    .font(.title2)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(RoundedRectangle(cornerRadius: 20)
                        .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
                
                TextField("UPI Address",text: $UPIAddress)
                    .font(.title2)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(RoundedRectangle(cornerRadius: 20)
                        .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
            }
            Button(action:{}){
                Text("Add Acount")
                    .foregroundColor(.black)
            }
            .frame(width:170,height: 50)
            .background(.yellow)
            .cornerRadius(24)
            .padding(.top,30)
        }
    }
}

#Preview {
    UPIAccDetailsView()
}
