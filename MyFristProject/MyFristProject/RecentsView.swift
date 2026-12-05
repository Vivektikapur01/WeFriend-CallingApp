//
//  RecentsView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 28/10/26.
//

import SwiftUI

struct RecentsView: View {
    @State private var isOn = false
    let column = [
        
        GridItem(.flexible())
    ]

    var body: some View {
        //NavigationStack{
        VStack{
//            HStack{
//                Image(systemName: "chevron.left")
//                    .font(.title2)
//                   
//                Spacer()
//                Text("Recents")
//                    .font(.largeTitle)
//                    .bold()
//                Spacer()
//                VStack{
//                   Text("Online")
//                    
//                    Toggle("",isOn: $isOn)
//                        .tint(.green)
//                       // .foregroundColor(.yellow)
//                        .frame(width:32,height: 25)
//                        
//                       // .background(.black)
//                }
//            }
//            .padding(.horizontal)
//            Divider()
//                .overlay(.black)
//                .padding(.horizontal)
//                .padding(.top)
//            HStack{
//                
//            }
            VStack{
                ScrollView(.vertical){
                    LazyVGrid(columns: column,spacing: 45){
                        ForEach(1..<20){ img in
                            HStack(spacing:20){
                                Image("Girl")
                                VStack(alignment: .leading){
                                    HStack{
                                        Image(systemName: "phone.fill")
                                        Text("user")
                                    }
                                    Text("00 nov,00:00")
                                }
                                Spacer()
                                Button(action:{}){
                                    HStack{
                                        Image(systemName: "phone.fill")
                                            .foregroundColor(.black)
                                        Text("Call")
                                            .foregroundColor(.black)
                                    }
                                }
                                .frame(width: 80,height: 30)
                                .background(.yellow)
                                .cornerRadius(24)
                            }
                        }
                    }
                }
            }
            .padding(.top)
        }
        .navigationTitle("Recents")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing){
                Toggle("",isOn: $isOn)
                    .tint(.green)
                    .frame(width:32,height: 25)
            //}
            }
        }
    }
}

#Preview {
    RecentsView()
}
