//
//  ConnectView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 23/11/26.
//

import SwiftUI

struct ConnectView: View {
    @State private var isSelected = false
    let column = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
       // NavigationStack{
            VStack{
                
                VStack{
                    HStack{
                        Image("CallBoy")
                        VStack{
                            Text("Vivek")
                                .font(.title)
                            HStack{
                                Text("Profile")
                                Button(action:{}){
                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(.black)
                                }
                            }
                        }
                        .padding(.horizontal)
                        Spacer()
                        HStack{
                            Image("Coin")
                            Text("540")
                            Divider()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 0)
                                        .stroke(.yellow,lineWidth: 2)
                                )
                            
                            Button(action:{
                                isSelected = true
                            }){
                                Text("+")
                                    .font(.title)
                                    .foregroundStyle(.black)
                                
                            }
                            
                        }
                        
                        .frame(width: 130,height: 55)
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke()
                        )
                    }
                    .padding(.horizontal)
                    HStack(spacing: 20){
                        Spacer()
                        Text("Connect Rooms")
                            .font(.title2)
                            .bold()
                        Spacer()
                        Button(action:{}){
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.black)
                        }
                        Button(action:{}){
                            Text("+")
                                .foregroundColor(.black)
                                .font(.title)
                        }
                        .frame(width: 25,height: 25)
                        .background(.yellow)
                        .cornerRadius(8)
                    }
                    .padding()
                    Divider()
                        .overlay(.black)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal){
                        LazyHGrid(rows: rows,spacing: 12){
                            Button(action:{}){
                                Text("Flirting")
                                    .font(.subheadline)
                                    .foregroundColor(.black)
                            }
                            .frame(width:95,height: 32)
                            .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
                            )
                            .cornerRadius(20)
                            Button(action:{}){
                                Text("Heartbreak")
                                    .font(.subheadline)
                                    .foregroundColor(.black)
                            }
                            .frame(width:130,height: 32)
                            
                            .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
                            )
                            .cornerRadius(20)
                            Button(action:{}){
                                Text("Friendship")
                                    .font(.subheadline)
                                    .foregroundColor(.black)
                            }
                            .frame(width:120,height: 32)
                            .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
                            )
                            .cornerRadius(20)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .padding()
                }
                
                ScrollView(.vertical){
                    LazyVGrid(columns: column,spacing: 50){
                        ForEach(1..<20){ img in
                            VStack{
                                Image("Girl")
                                    .frame(width:60,height: 60)
                                    .background(Circle().fill(.pink.opacity(0.15)))
                                    
                                    .overlay(alignment: .bottom){
                                        
                                        Text("Hindi")
                                            .font(.subheadline)
                                            .frame(width: 50,height: 15)
                                            .background(.white)
                                            .overlay(RoundedRectangle(cornerRadius: 24)
                                                .stroke(.gray)
                                            )
                                            .offset(y: 4)
                                    }
                                
                                HStack{
                                    Image(systemName: "video.fill")
                                    Text("User")
                                        .font(.title2)
                                }
                                .padding(.top,10)
                            }
                        }
                        
                    }
                    
                }
                
                HStack(spacing: 15){
                    Button(action:{}){
                        VStack{
                            HStack{
                                Image(systemName: "phone.fill")
                                    .foregroundColor(.black)
                                Text("Random")
                                    .foregroundColor(.black)
                            }
                            HStack{
                                Image("Coin")
                                Text("10/min")
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    .frame(width: 165,height: 64)
                    .background(.yellow)
                    .cornerRadius(30)
                    HStack{
                        Button(action:{}){
                            VStack{
                                HStack{
                                    Image(systemName: "video.fill")
                                        .foregroundColor(.black)
                                    Text("Random")
                                        .foregroundColor(.black)
                                }
                                HStack{
                                    Image("Coin")
                                    Text("10/min")
                                        .foregroundColor(.black)
                                }
                            }
                        }
                        .frame(width: 165,height: 64)
                        .background(.yellow)
                        .cornerRadius(30)
                    }
                }
            }
            .navigationDestination(isPresented:$isSelected){
                weFrndCoinView()
            }
        //}
    }
}

#Preview {
    ConnectView()
}
