//
//  TransactionHiatoryView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 30/10/26.
//

import SwiftUI

enum OnPage{
    case Coins
    case Spends
}
struct TransactionHistoryView: View {
    @State private var selectedView: OnPage = .Coins
    @State private var isSelected = false
    var body: some View {
        //NavigationStack{
            VStack{
            
                HStack(spacing: 10){
                    Button(action:{withAnimation(.easeInOut){
                        selectedView = .Coins
                    }
                    }){
                        Text("Coins")
                            .foregroundColor(.black)
                    }
                    .frame(width: 80,height: 35)
                    .background(selectedView == .Coins ?  Color.yellow : Color.yellow.opacity(0.4))
                    .cornerRadius(20)
                    
                    Button(action:{withAnimation(.easeInOut ){
                        selectedView = .Spends
                    }
                    }){
                        Text("Spends")
                            .foregroundColor(.black)
                    }
                    .frame(width: 80,height: 35)
                    .background(selectedView == .Spends ?  Color.yellow : Color.yellow.opacity(0.4))
                    .cornerRadius(20)
                    Spacer()
                }
                .padding()

                VStack{
                        if selectedView == .Coins {

                            ScrollView(.vertical) {
                                CoinsView()
                            }
                        } else if selectedView == .Spends {

                            ScrollView(.vertical) {
                                SpendsView()
                            }
                        }
                }
                
                
            }
            .navigationTitle("Transaction History")
            .navigationBarTitleDisplayMode(.inline)
       // }
    }
}

#Preview {
    TransactionHistoryView()
}
