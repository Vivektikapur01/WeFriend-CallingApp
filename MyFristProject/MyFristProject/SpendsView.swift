//
//  SpendsTransactionHistoryView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 31/10/26.
//

import SwiftUI

struct SpendsView: View {
    var onSpends: () -> Void = {}
    @State private var isSelected = false
    var body: some View {
       
        ScrollView{
            ForEach(1..<10){ Spenders in
                VStack{
                HStack(spacing: 20){
                    Image("GirlWithLoket")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                    VStack(alignment: .leading){
                        HStack{
                            Image(systemName: "phone.fill")
                                .font(.title2)
                                .foregroundColor(.black)
                            Text("vivek")
                                .font(.title2)
                                .bold()
                        }
                        Text("04,sep,2025.01:41 PM")
                        Text("Order Id: ajdk5522")
                    }
                    Image("Coin")
                    Text("25")
                }
                    Divider()
                        .overlay(.black)
                        .padding(.horizontal)
            }
        }
            
    }
        
    }
 }

#Preview {
    SpendsView()
}
