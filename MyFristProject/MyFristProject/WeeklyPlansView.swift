//
//  WeeklyPlansView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 05/11/26.
//

import SwiftUI

struct WeeklyPlansView: View {
    var onWeeklyPlans: () -> Void = {}
    var body: some View {
        VStack{
            Text("Chose daly or get them all at once")
                .font(.title2)
                .bold()
                .padding(.bottom,30)
            ScrollView(.vertical){
                VStack{
                    VStack(alignment: .leading){
                        HStack{
                            Spacer()
                            Text("Best Values")
                                .frame(width:98,height: 27)
                                .foregroundColor(.yellow)
                                .background(.black)
                            // .cornerRadius()
                                .padding(.trailing,-15)
                                .padding(.top,-15)
                        }
                        
                        VStack(alignment: .leading){
                            Text("Max savings")
                            Text("For casual daly conversations")
                        }
                    }
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal)
                    HStack(spacing: 20){
                        VStack(alignment: .leading,spacing:2 ){
                            Circle()
                                .stroke(.yellow)
                                .frame(width:16,height: 16)
                            HStack{
                                Text("850")
                                    .font(.title3)
                                    .bold()
                                Text("Coins")
                                    .font(.subheadline)
                            }
                            HStack(spacing:2){
                                Image("Coin")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:8,height: 9)
                                Text("All Coins at once")
                                    .font(.subheadline)
                            }
                            
                        }
                        .frame(width:148)
                        .frame(height: 86)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                        )
                        VStack(alignment: .leading,spacing:2 ){
                            HStack{
                                Circle()
                                    .stroke(.yellow)
                                    .frame(width: 16,height: 16)
                                Spacer()
                                HStack{
                                    Text("+250Free")
                                        .font(.system(size:8))
                                }
                                .frame(width: 60,height: 16)
                                .background(.yellow)
                                
                                .cornerRadius(12)
                            }
                            .padding(.horizontal)
                            HStack{
                                Text("850")
                                    .font(.title3)
                                    .bold()
                                Text("Coins")
                                    .font(.subheadline)
                            }
                            HStack(spacing:2){
                                Image("Coin")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:8,height: 9)
                                Text("All Coins at once")
                                    .font(.subheadline)
                            }
                            
                        }
                        .frame(width:148)
                        .frame(height: 86)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                        )
                    }
                    .padding(.horizontal)
                    // VStack(alignment: .center){
                    Button(action:{}){
                        Text("Pay 499")
                        // }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height:46)
                    .background(.yellow)
                    .cornerRadius(24)
                    .padding(.horizontal,30)
                    .padding(.top,8)
                    Text("+250 extra Coins vs buying bundeles")
                    VStack(alignment: .leading){
                        Text("Rules")
                        
                        
                            .font(.title2)
                            .bold()
                        Text(". Lorem ipsum dolor sit amet consectetur.varius\n  tempus euismod sed at. ")
                            .font(.subheadline)
                        Text(". Lorem ipsum dolor sit amet consectetur. varius")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal,10)
                    
                }
                .frame(width:353)
                .frame(height: 367)
                .overlay(RoundedRectangle(cornerRadius: 12)
                    .stroke(.yellow)
                )
                VStack{
                    VStack(alignment: .leading){
                        HStack{
                            Spacer()

                        }
                        
                        VStack(alignment: .leading){
                            Text("Max savings")
                            Text("For casual daly conversations")
                        }
                    }
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal)
                    HStack(spacing: 20){
                        VStack(alignment: .leading,spacing:2 ){
                            Circle()
                                .stroke(.yellow)
                                .frame(width:16,height: 16)
                            HStack{
                                Text("850")
                                    .font(.title3)
                                    .bold()
                                Text("Coins")
                                    .font(.subheadline)
                            }
                            HStack(spacing:2){
                                Image("Coin")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:8,height: 9)
                                Text("All Coins at once")
                                    .font(.subheadline)
                            }
                            
                        }
                        .frame(width:148)
                        .frame(height: 86)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                        )
                        VStack(alignment: .leading,spacing:2 ){
                            HStack{
                                Circle()
                                    .stroke(.yellow)
                                    .frame(width: 16,height: 16)
                                Spacer()
                                HStack{
                                    Text("+250Free")
                                        .font(.system(size:8))
                                }
                                .frame(width: 60,height: 16)
                                .background(.yellow)
                                
                                .cornerRadius(12)
                            }
                            .padding(.horizontal)
                            HStack{
                                Text("850")
                                    .font(.title3)
                                    .bold()
                                Text("Coins")
                                    .font(.subheadline)
                            }
                            HStack(spacing:2){
                                Image("Coin")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:8,height: 9)
                                Text("All Coins at once")
                                    .font(.subheadline)
                            }
                            
                        }
                        .frame(width:148)
                        .frame(height: 86)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.yellow)
                        )
                    }
                    .padding(.horizontal)
                    // VStack(alignment: .center){
                    Button(action:{}){
                        Text("Pay 499")
                        // }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height:46)
                    .background(.yellow)
                    .cornerRadius(24)
                    .padding(.horizontal,30)
                    .padding(.top,8)
                    Text("+250 extra Coins vs buying bundeles")
                    VStack(alignment: .leading){
                        Text("Rules")
                        
                        
                            .font(.title2)
                            .bold()
                        Text(". Lorem ipsum dolor sit amet consectetur.varius\n  tempus euismod sed at. ")
                            .font(.subheadline)
                        Text(". Lorem ipsum dolor sit amet consectetur. varius")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal,10)
                    
                }
                .frame(width:353)
                .frame(height: 367)
                .overlay(RoundedRectangle(cornerRadius: 12)
                    .stroke(.yellow)
                )
                .padding(.top,20)
            }
        }
    }
}

#Preview {
    WeeklyPlansView()
}
