//
//  EditAvatarView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 12/11/26.
//

import SwiftUI

struct EditAvatarView: View {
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
                .frame(width: 120,height: 120)
                .overlay(RoundedRectangle(cornerRadius: 100)
                .stroke(.yellow,lineWidth: 5)
                         )
                .padding(.vertical,20)
            Divider()
                .overlay(.black)
                .padding(.horizontal)
                .padding(.bottom,20)
        }
    }
}

#Preview {
    EditAvatarView()
}
