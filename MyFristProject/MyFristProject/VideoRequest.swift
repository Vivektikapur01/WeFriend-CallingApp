//
//  SwiftUIView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 01/11/26.
//

import SwiftUI

struct VideoRequestView: View {
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "phone.fill")
                    .font(.title)
                Image(systemName: "chevron.right")
                    .font(.title)
                    
                Image(systemName: "chevron.right")
                    .font(.title)
                    .bold()
                Image(systemName: "video.fill")
                    .font(.title)
            }
            Text("Video request recieved")
                .font(.title2)
                .bold()
            Text("Rahul wants to see you on video call.")
            Button(action: {}){
                Text("Accept")
                    .foregroundColor(.black)
            }
            .frame(width: 250,height: 50)
            .background(.yellow)
            .cornerRadius(24)
            Button(action: {}){
                Text("Accept")
                    .foregroundColor(.black)
            }
            .frame(width: 250,height: 50)
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.yellow,lineWidth: 2)
            )
        }
    }
}

#Preview {
    VideoRequestView()
}
