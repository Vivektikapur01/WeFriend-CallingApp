//
//  RechargNowView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 01/11/26.
//

import SwiftUI

struct RechargNowView: View {
    let rows = [
        GridItem(.flexible())
    ]
    var body: some View {
        VStack{
            HStack(spacing: 20){
                Text("00:00:00")
                    .font(.title2)
                Image(systemName: "xmark.circle")
                    .font(.title2)
            }
            .frame(width:170,height: 40)
            .background(.yellow.opacity(0.5))
            .cornerRadius(24)
            Text("Add coins to keep talking")
                .font(.title)
                .bold()
                .padding(.vertical,25)
            ScrollView(){
                LazyHGrid(rows: rows,spacing: 20){
                    ForEach(1...3, id: \.self){row in
                        VStack{
                            Text("3 min")
                                .font(.title2)
                                .bold()
                            HStack{
                                Image("Coin")
                                Text("50")
                            }
                            HStack{
                                Text("19")
                                    .font(.title2)
                            }
                                .foregroundColor(.orange)
                               
                        }
                            .frame(width: 109,height: 176)
                            .background(LinearGradient(colors:[.yellow,.white],startPoint: .top,endPoint: .bottom))
                            .cornerRadius(12)
                            .overlay(alignment: .bottom){
                                Text("14% off")
                                    //.foregroundColor(.white)
                                    .frame(width:75,height: 20)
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
                            .overlay{
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.yellow.opacity(0.5),lineWidth: 2)
                            }
                    }
                }
                .padding(.horizontal)
            }
            Button(action:{}){
                Text("Recharg Now")
                    .font(.title2)
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(.yellow)
            .cornerRadius(50)
            .padding(.bottom,20)
            .padding(.horizontal,30)
        }
        
    }
}

#Preview {
    RechargNowView()
}
