//
//  UserProFileView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 27/10/26.
//

import SwiftUI

struct HomeView: View {
    @Binding var isCoinViewPresented: Bool
    @State private var isSelected = false
    @State private var isProfile = false
    let rows = [
        GridItem(.flexible())
    ]
    
    let columns = [
      GridItem(.flexible()),
      GridItem(.flexible()),
      GridItem(.flexible())
      ]
    
    var body: some View {
        NavigationStack{
        VStack{
            HStack{
                Image("CallBoy")
                    .overlay(
                        Circle()
                            .stroke(Color.yellow)
                        
                    )
                VStack{
                    Text("Vivek")
                        .font(.title)
                    HStack{
                        // Text("Profile")
                        Button(action:{
                            isProfile = true
                        }){
                            Text("Profile")
                                .foregroundStyle(.black)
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
                        //isCoinViewPresented = true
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
            
            ScrollView(.horizontal){
                LazyHGrid(rows: rows,spacing: 15){
                    ForEach(1...3, id: \.self){row in
                        HStack{}
                            .frame(width: 260,height: 70)
                            .background(.yellow)
                            .cornerRadius(12)
                    }
                }
            }
            .padding(.horizontal)
            HStack{
                Text("weFrnd connect")
                    .font(.title)
                    .bold()
                Spacer()
                HStack{
                    Text("Creat Room")
                        .font(.subheadline)
                    Button(action:{}){
                        Text("+")
                            .foregroundStyle(.black)
                            .font(.title)
                            .frame(width: 22)
                        
                            .background(Circle().fill(Color.yellow))
                        
                    }
                }
                .frame(width: 113,height: 40)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke()
                )
            }
            .padding(.top,-40)
            .padding(.bottom,30)
            .padding(.horizontal)
            ScrollView(.vertical){
                LazyVGrid(columns: columns,spacing: 20){
                    ForEach(1...30, id: \.self){col in
                        VStack{
                            Image("Girl")
                            Button(action:{}){
                                Text("Join")
                                    .foregroundStyle(.black)
                                    .frame(width:60,height: 20)
                                    .background(.yellow)
                                    .cornerRadius(24)
                            }
                        }
                        .frame(width: 109,height: 176)
                        .background(LinearGradient(colors:[.yellow,.white],startPoint: .top,endPoint: .bottom))
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
            }
            
        }
        
        
    }
        
        .navigationDestination(isPresented: $isSelected){
                weFrndCoinView()
            }
        .navigationDestination(isPresented: $isProfile){
            MyProfileView()
        }
        
    }
//        }
    }

#Preview {
    HomeView(isCoinViewPresented: .constant(false))
}
