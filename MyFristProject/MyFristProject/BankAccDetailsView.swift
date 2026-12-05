//
//  BankDetailsView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct BankAccDetailsView: View {
    @State private var accountHolderName = ""
    @State private var accountNoumber = ""
    @State private var IFSCCode = ""
    @State private var bankName = ""
    var body: some View {
        VStack{
            VStack(alignment: .leading,spacing: 15){
                Text("Account details")
                    .font(.title2)
                    .bold()
                    .padding(.leading)
                TextField("Account Holder name",text: $accountHolderName )
                    .padding(.horizontal)
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
                TextField("Bank Account Name",text: $accountHolderName )
                    .padding(.horizontal)
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
                TextField("Bank IFSC Code",text: $accountHolderName )
                    .padding(.horizontal)
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
                TextField("Bank Name",text: $accountHolderName )
                    .padding(.horizontal)
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                    )
                    .padding(.horizontal,20)
                TextField("City",text: $accountHolderName )
                    .padding(.horizontal)
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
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
    BankAccDetailsView()
}
