//
//  CoinBundelView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 14/11/26.
//

import SwiftUI
let coinBundles: [[String: String]] = [
 ["coins":"70000", "price": "19999", "discount": "Save 60%"],
 ["coins":"80000", "price": "999", "discount": "Save 50%"],
["coins":"90000", "price": "1999", "discount": "Save 60%"],
 ["coins":"60000", "price": "10000", "discount": "Save 40%"],
 ["coins":"9000", "price": "9999", "discount": "Save 60%"],
 ["coins":"10000", "price": "11111", "discount": "Save 30%"],
 ["coins":"2000", "price": "99", "discount": "Save 70%"],
 ["coins":"50000", "price": "11111", "discount": "Save 30%"],
 ["coins":"300", "price": "99", "discount": "Save 70%"]
]
let columns = [
 GridItem(.flexible()),
 GridItem(.flexible()),
 GridItem(.flexible())
]
struct CoinBundlesView: View {
   // @Binding var selectedView: OnbordingPage
    var body: some View {
        VStack{
            ScrollView{
                LazyVGrid(columns: columns,spacing: 20){
                    ForEach(coinBundles, id: \.self){bundle in
                        VStack(spacing: 4){
                            Image("coins")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 50,height: 40)
                            Text(bundle["coins"] ?? "")
                                .bold()
                            Text("coins")
                                .foregroundStyle(.gray)
                            
                            Text(bundle["price"] ?? "")
                                .foregroundStyle(.orange)
                            
                        }
                        
                        //////////
                        
                        .padding(.bottom,10)
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        //.shadow(color: .yellow,radius: 2,x: //0,y: 3)
                        
                        .overlay{
                            RoundedRectangle(cornerRadius: 12)
                         .stroke(Color.yellow.opacity(0.5),lineWidth: 2)
                        }
                        
                        .overlay(alignment: .bottom){
                            Text(bundle["discount"] ?? "")
                                .font(.system(size: 10, weight: .medium))
                                .foregroundStyle(.white)
                                .frame(width: 95,height: 20)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 35/255, green: 190/255, blue: 150/255),
                                            Color(red: 30/255, green: 140/255, blue: 190/255)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                 .clipShape(Capsule())
                                 .offset(y: 10)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    CoinBundlesView()
}
