//
//  WalletView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 05/11/26.
//

import SwiftUI
let rows = [
    GridItem(.flexible())
]
struct WalletView: View {
    var body: some View {
        VStack{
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
                Text("Wallet")
                    .font(.title)
                    .bold()
                Spacer()
                
            }
            .padding(.horizontal)
            Divider()
                .overlay(.black)
            
                .bold()
                .padding(.horizontal)
                .padding(.bottom,15)
        }
        ZStack{
            Image("Stars")
             VStack{
            HStack(spacing: 40){
                VStack{
                    Text("Coins")
                        .bold()
                    HStack{
                        Image("Coin")
                        Text("900")
                            .font(.title2)
                            .bold()
                    }
                }
                Image(systemName: "arrow.left.arrow.right")
                    .font(.title2)
                    .frame(width: 46,height: 46)
                    .background(Circle().fill(.yellow.opacity(0.4)))
                VStack{
                    Text("Amount")
                        .font(.title2)
                        .bold()
                    Text("500")
                        .font(.title2)
                        .bold()
                }
            }
            Button(action:{}){
                Text("Withdraw")
                    .foregroundColor(.black)
            }
            
            .frame(width: 303,height: 49)
            .background(.yellow)
            .cornerRadius(24)
            .padding()
        }
            }
            .overlay(
                UnevenRoundedRectangle(
                    topLeadingRadius:20,
                    topTrailingRadius: 20
                )
                    .stroke(.yellow)
            )
            
        HStack{
            Text("Conversion rate:")
                .font(.title2)
                .foregroundColor(.white)
            Image("Coin")
        }
        .frame(width:353,height: 60)
        .background(.black)
        .clipShape(
            UnevenRoundedRectangle(
                bottomLeadingRadius:20,
                bottomTrailingRadius: 20
            )
        )
        .padding(.top,-8)
        VStack(alignment: .leading){
            Text("Level up for batter converssion rate!")
                .font(.title3)
                .bold()
                .padding(.top,30)
                .padding(.bottom,10)
            HStack{
                Image("GirlWithLoket")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80,height: 80)
                VStack{
                    HStack{
                        Text("Bronze")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.title2)
                            .foregroundColor(.black)
                            .padding(.horizontal,-5)
                        Image(systemName: "chevron.right")
                            .font(.title2)
                            .foregroundColor(.black)
                            .padding(.horizontal,0)
                        Spacer()
                        Text("Silver")
                    }
//                    GeometryReader{geometry in
//                        let totalWidth = geometry.size.width
//                        let progressWidth = (comleted / total) * totalWidth
//                        ZStack(alignment: .leading){
//                            RoundedRectangle(cornerRadius: 10)
//                                .fill(.gray)
//                                .frame(height: 20)
//                            RoundedRectangle(cornerRadius: 10)
//                                .fill(.yellow)
//                                .frame(width: max(progressWidth,20),height: 20)
//                            
//                        }
//                                  }
                    
                    ProgressView(value: 4.0,total: 6.0)
                        .tint(.yellow)
                }

            }
           // .padding(.horizontal)
            
           ScrollView(.horizontal){
                LazyHGrid(rows: rows,spacing: 15){
                
                    ForEach(1...3, id: \.self){row in
                        HStack{}
                            .frame(width: 260,height: 70)
                            .background(.yellow)
                            .cornerRadius(12)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .interactive))
                .frame(height: 90)
               }
//            TabView{
//               ForEach(1...3, id: \.self){row in
////                    HStack{}
////                        .frame(width: 260,height: 70)
////                        .background(.yellow)
////                        .cornerRadius(12)
//                }
//            }
//            .tabViewStyle(.page(indexDisplayMode: .always))
//            .indexViewStyle(.page(backgroundDisplayMode: .always))
//            .frame(height: 90)
            Text("Transaction History")
                .font(.title)
                .bold()
                //.multilineTextAlignment(.leading)
                .padding(.vertical,30)
            HStack{
                Image(systemName: "checkmark.circle.fill")
                    .font(.title)
                    .foregroundColor(.green)
                VStack(alignment: .leading){
                    Text("Withdraw (Arrives in 2 hrs)")
                        .font(.title3)
                        .bold()
                    Text("04 sep,2026.01:30 PM. Request Approved")
                        .font(.subheadline)
                    Text("Transection Id: asd123")
                }
                Text("125")
            }
            Divider()
                .overlay(.black)
                .padding()
        }
        .padding(.horizontal)
        
    }
}

#Preview {
    WalletView()
}
