//
//  weFrndCoinView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 25/10/26.
//

import SwiftUI

enum OnbordingPage{
    case CoinBundles
    case WeeklyPlans
}

struct weFrndCoinView: View {
    @State private var selectedView: OnbordingPage = .CoinBundles
    @State private var selectedTab = false
    @State private var tab = false
    var body: some View {
       // NavigationStack{
        VStack{

         // Divider()
            Rectangle()
                .fill(.black.opacity(0.4))
                .frame(maxWidth: .infinity)
                .frame(height: 1)
                .padding(.horizontal)
                .padding(.vertical,10)
   
            ZStack{
                LinearGradient(
                    colors: [.yellow,.white],startPoint: .leading,endPoint: .trailing)
                HStack{
                    VStack{
                        Text("Availabale Coins")
                            .font(.title2)
                            .foregroundStyle(.gray)
                            .padding(.leading,6)
                        HStack{
                            Text("100")
                                .font(.largeTitle)
                                .bold()
                            
                            Image("Coin")
                                .resizable()
                                .frame(width:25,height: 25)
                        }
                        .padding(.leading,-40)
                    }
                    Spacer()
                    Image("tiltedwfLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width:200)
                        .frame(maxHeight: .infinity)
                        .bold()
                }
                
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .cornerRadius(20)
            .padding(.horizontal)
            ZStack{
                Color(.yellow)
                HStack{
                    Button(action:{withAnimation(.easeInOut){
                        selectedView = .CoinBundles
                    }
                    }){
                        Text("Coin Bundes")
                            .foregroundColor(selectedTab == false ? .black: .gray)
                            .frame(width: 131,height: 31)
                            .background(selectedView == .CoinBundles ? Color(red: 255/255,green: 234/255, blue: 175/255,opacity: 1) : Color.clear)
                            .cornerRadius(20)
                    }
                    Button(action: {withAnimation(.easeInOut){
                        selectedView = .WeeklyPlans
                    }
                    }){
                        Text("Weekly Plans")
                            .foregroundColor(selectedView == .WeeklyPlans ? .black: .gray)
                            .frame(width: 131,height: 31)
                            .background(selectedView == .WeeklyPlans ? Color(red: 255/255,green: 234/255,blue: 175/255,opacity: 1): Color.clear)
                            .cornerRadius(20)
                    }
                }
            }
            .frame(width: 280,height: 40)
            .cornerRadius(24)
            .padding(.top,10)
            ZStack{
                Color(red:232/255,green: 245/255,blue: 233/255)
                VStack(alignment: .leading){
                    VStack(alignment: .leading,spacing: 0){
                        Text("weekly plans")
                            .font(.subheadline)
                            .multilineTextAlignment(.leading)
                            .frame(width: 93,height: 18,alignment: .leading)
                        
                            .background(.green)
                            .cornerRadius(12)
                            .padding(.top,8)
                    }
                    
                    
                    HStack{
                        Text("Get 250 extra coins for the same 499")
                            .font(.subheadline)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.title2)
                    }
                    HStack(spacing: 2){
                        Text("More coins")
                            .font(.subheadline)
                        
                        Text(".")
                            .font(.title)
                            .bold()
                            .padding(.bottom,12)
                        
                        Text("same price")
                            .font(.subheadline)
                        Text(".")
                        
                            .font(.title)
                            .bold()
                            .padding(.bottom,12)
                        
                        Text("Tap to see photos")
                    }
                }
                .padding(.horizontal)
            }
            .frame(width: 360,height: 100)
            .cornerRadius(24)
            .padding()
            
            //////////////////////////////////////////////
            
            VStack{
                    if selectedView == .CoinBundles {

                        ScrollView(.vertical) {
                            CoinBundlesView()
                        }
                    } else if selectedView == .WeeklyPlans {

                        ScrollView(.vertical) {
                            WeeklyPlansView()
                        }
                    }
            }
            
            //////////////////////////////////////////////
            Spacer()
            VStack{
                
                Button(action:{
                   selectedTab = true
                })
                {
                    Text("Add amount")
                }
                .frame(width: 350,height: 50)
                
                .background(.yellow)
                .cornerRadius(24)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 75)
        }
        .navigationTitle("Dashboard")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {

            // Right side button
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    tab = true
                } label: {
                    Image(systemName: "clock.arrow.circlepath")
                }
            }
        }
        .navigationDestination(isPresented: $selectedTab){
            Order_DetailView()
        }
        .navigationDestination(isPresented: $tab){
            TransactionHistoryView()
        }
    //}
    }
}

#Preview {
    weFrndCoinView()
}

