//
//  ConnectTabsView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 24/11/26.
//

import SwiftUI
enum Tab: String, CaseIterable{
    case home = "Home"
    case connect = "Connect"
    case recants = "Recants"
    
    var icon: String{
        switch self {
        case .home:
            return "house.fill"
        
        case .recants:
            return "clock.fill"
        case . connect:
            return "phone.fill"
        
        }
    }
}
struct ConnectTabsView: View {
    let rows = [
        GridItem(.flexible())
    ]
    @State private var isCoinViewPresented = false
    @State private var isSeclected = false
    @State private var selectedTab: Tab = .home

    var body: some View {
        NavigationStack{
            VStack{
                VStack(spacing: 0){
                    Group{
                        switch selectedTab {
                        case .home:
                            HomeView(isCoinViewPresented:$isCoinViewPresented)
                       
                        case .recants:
                            RecentsView()
                        case .connect:
                            ConnectView()
                        }
                    }
                    Spacer()
                    // custom Tab Bar
                    HStack(spacing: 50){
                        ForEach(Tab.allCases, id: \.self){ tab in
                            Button{
                                selectedTab = tab
                            }label: {
                                VStack{
                                    Image(systemName: tab.icon)
                                    Text(tab.rawValue)
                                }
                                .font(.subheadline)
                                .frame(width:75,height: 55)
                                .foregroundColor(.black)
                                .background(selectedTab == tab ? .yellow : .clear)
                                .cornerRadius(40)
                                
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 65)
                    .overlay(RoundedRectangle(cornerRadius:100)
                        .stroke(.yellow.opacity(0.9))
                    )
                    .padding(.horizontal,30)
                }
            }
//            .navigationDestination(
//                            isPresented: $isCoinViewPresented
//                        ) {
//                            weFrndCoinView()
//                        }
       }
    }
}

#Preview {
    ConnectTabsView()
}
