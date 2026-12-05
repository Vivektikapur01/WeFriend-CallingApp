//
//  ConnectRoomsView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 02/11/26.
//

//import SwiftUI
//enum Tab: String, CaseIterable{
//    case home = "Home"
//    case recants = "Recants"
//    case connect = "Connect"
//    
//    var icon: String{
//        switch self {
//        case .home:
//            return "house.fill"
//        case .recants:
//            return "clock.fill"
//        case . connect:
//            return "person.fill"
//        }
//    }
//}
//
//
//struct ConnectRoomsView: View {
//    
//    let rows = [
//        GridItem(.flexible())
//    ]
//    
//    @State private var isSeclected = false
//    @State private var selectedTab: Tab = .home
//    var body: some View {
//        VStack{
//            HStack{
//               Image("CallBoy")
//                VStack{
//                    Text("Vivek")
//                        .font(.title)
//                    HStack{
//                        Text("Profile")
//                        Button(action:{}){
//                            Image(systemName: "chevron.right")
//                                .foregroundStyle(.black)
//                        }
//                    }
//                }
//                .padding(.horizontal)
//                Spacer()
//                HStack{
//                    Image("Coin")
//                        Text("540")
//                    Divider()
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 0)
//                                .stroke(.yellow,lineWidth: 2)
//                        )
//                    
//                    Button(action:{}){
//                        Text("+")
//                            .font(.title)
//                            .foregroundStyle(.black)
//                        
//                    }
//                    
//                }
//                
//                .frame(width: 130,height: 55)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 24)
//                        .stroke()
//                )
//            }
//            .padding(.horizontal)
//            HStack(spacing: 20){
//                Spacer()
//                Text("Connect Rooms")
//                    .font(.title2)
//                    .bold()
//                Spacer()
//                Button(action:{}){
//                    Image(systemName: "magnifyingglass")
//                        .foregroundColor(.black)
//                }
//                Button(action:{}){
//                    Text("+")
//                        .foregroundColor(.black)
//                        .font(.title)
//                }
//                .frame(width: 25,height: 25)
//                .background(.yellow)
//                .cornerRadius(8)
//            }
//            .padding()
//            Divider()
//                .overlay(.black)
//                .padding(.horizontal)
//            
//            ScrollView(.horizontal){
//                LazyHGrid(rows: rows){
//                Button(action:{}){
//                    Text("Flirting")
//                        .font(.subheadline)
//                        .foregroundColor(.black)
//                }
//                .frame(width:95,height: 32)
//                .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
//                )
//                .cornerRadius(20)
//                Button(action:{}){
//                    Text("")
//                }
//                .frame(width:95,height: 32)
//                    
//                .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
//                )
//                .cornerRadius(20)
//                Button(action:{}){
//                    Text("")
//                }
//                .frame(width:95,height: 32)
//                .background(Color(red:255/255,green:234/255,blue:174/255).opacity(1)
//                )
//                .cornerRadius(20)
//            }
//            }
//            .frame(maxWidth: .infinity)
//            .frame(height: 60)
//            .padding()
//
//            Spacer()
//
//            .padding()
//        }
//
//        
//        ////////////////////new
//         
//        VStack(spacing: 0){
//            Group{
//                switch selectedTab {
//                case .home:
//                   // HomeView()
//                case .recants:
//                    RecentsView()
//                case .connect:
//                   ConnectView()
//                }
//                   }
//            Spacer()
//            // custom Tab Bar
//            HStack(spacing: 10){
//                ForEach(Tab.allCases, id: \.self){ tab in
//                    Button{
//                        selectedTab = tab
//                    }label: {
//                        VStack{
//                            Image(systemName: tab.icon)
//                            Text(tab.rawValue)
//                        }
//                    }
//                }
//            }
//           }
//       
//        
//        /////////////////////
//    }
//}

//#Preview {
//    ConnectRoomsView()
//}




//            HStack(spacing: 15){
//                Button(action:{}){
//                    VStack{
//                        HStack{
//                            Image(systemName: "phone.fill")
//                                .foregroundColor(.black)
//                            Text("Random")
//                                .foregroundColor(.black)
//                        }
//                        HStack{
//                            Image("Coin")
//                            Text("10/min")
//                                .foregroundColor(.black)
//                        }
//                    }
//                }
//                        .frame(width: 165,height: 64)
//                        .background(.yellow)
//                        .cornerRadius(30)
//                HStack{
//                    Button(action:{}){
//                        VStack{
//                            HStack{
//                                Image(systemName: "video.fill")
//                                    .foregroundColor(.black)
//                                Text("Random")
//                                    .foregroundColor(.black)
//                            }
//                            HStack{
//                                Image("Coin")
//                                Text("10/min")
//                                    .foregroundColor(.black)
//                            }
//                        }
//                    }
//                    .frame(width: 165,height: 64)
//                    .background(.yellow)
//                    .cornerRadius(30)
//                }
//            }





//        TabView{
//            HStack(spacing: 60){
//
//                Button(action:{}){
//                    VStack{
//                        Image(systemName: "house.fill")
//                            .font(.title2)
//                            .foregroundColor(.black)
//                        Text("Home")
//                            .font(.subheadline)
//                            .foregroundColor(.black)
//                    }
//                }
//                Button(action:{}){
//                    VStack{
//                        Image(systemName: "phone.fill")
//                            .foregroundColor(.black)
//                            .font(.title2)
//                        Text("Connect")
//                            .foregroundColor(.black)
//                            .font(.subheadline)
//                    }
//                }
//                .frame(width:76,height: 55)
//                .background(.yellow)
//                .cornerRadius(30)
//
//                Button(action:{}){
//                    VStack{
//                        Image(systemName: "clock.fill")
//                            .font(.title2)
//                            .foregroundColor(.black)
//                        Text("Recant")
//                            .font(.subheadline)
//                            .foregroundColor(.black)
//                    }
//                }
//
//            }
//            }
//        .tabViewStyle(.page(indexDisplayMode: .never))
//
//        .frame(maxWidth: .infinity)
//        .frame(height: 70)
//        .overlay(RoundedRectangle(cornerRadius:30 )
//            .stroke(.yellow,lineWidth: 2)
//            .padding(.horizontal,20)
//        )



