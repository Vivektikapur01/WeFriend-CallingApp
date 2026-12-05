//
//  RatingView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 07/11/26.
//

import SwiftUI

struct RatingView: View {
    @State private var rating = 0
    @State private var message = ""
    var body: some View {
        VStack{
            HStack{
                Button(action:{}){
                    Image(systemName: "chevron.left")
                        .font(.title)
                        .foregroundColor(.black)
                }
                Spacer()
                Text("Rating")
                    .font(.title)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            Divider()
                .overlay(.black)
                .padding(.horizontal)
                .padding(.bottom,20)
            Image("CallBoy")
                .resizable()
                .scaledToFit()
                .frame(width:120,height: 120)
                .overlay(RoundedRectangle(cornerRadius: 100)
                    .stroke(.yellow,lineWidth: 5)
            )
                .padding()
            Text("How was Vivek?")
                .font(.title2)
                .bold()
//            Button(action:{
//                isSelected = true
//            }){
//                //Image("RatingStars")
//                Image(systemName: "star")
//
//            }
//            //.background(isSelected == true ? .yellow : .clear)
            
            HStack{
                ForEach(1...5, id: \.self){ star in
                    Button{
                        rating = star
                    } label: {
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 32,height: 32)
                            .foregroundStyle(star <= rating ? .yellow : .gray)
                    }
                }
            }
            
             TextField("Send anonymous message hear",text: $message)
            .frame(maxWidth: .infinity)
            .frame(height: 150)
            
            .overlay(RoundedRectangle(cornerRadius: 12)
                .stroke(.yellow)
            )
            .padding(20)
            Spacer()
            HStack{
                Image("Exclamationmark")
                    .resizable()
                    .frame(width:20,height: 20)
                Text("Report this user to weFrnd team")
                    .font(.title3)
                    .foregroundColor(.red)
            }
            Button(action:{}){
                Text("Submit")
                    .font(.title2)
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(.yellow.opacity(0.4))
            .cornerRadius(24)
            .padding(.horizontal,30)
        }
    }
}

#Preview {
    RatingView()
}
