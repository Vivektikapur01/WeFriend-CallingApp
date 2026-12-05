//
//  MyProfileView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 06/11/26.
//

import SwiftUI

struct MyProfileView: View {
    @State private var isEditProfile = false
    var body: some View {
       // NavigationStack{
        VStack{
            //            HStack{
            //                Button(action:{}){
            //                    Image(systemName: "chevron.left")
            //                        .font(.title)
            //                        .foregroundColor(.black)
            //                }
            //                Spacer()
            //                Text("My Profile")
            //                    .font(.title)
            //                    .bold()
            //
            //                Spacer()
            //            }
            //            .padding(.horizontal)
            //            Divider()
            //                .overlay(.black)
            //                .padding(.horizontal)
            //                .padding(.bottom,20)
            HStack(spacing:20){
                Image("CallBoy")
                VStack(alignment: .leading){
                    Text("Vivek")
                        .font(.title3)
                        .bold()
                    Text("8858585859")
                        .bold()
                }
                Spacer()
                Button(action:{
                    isEditProfile = true
                }){
                    Image("edit")
                }
            }
            .padding(.horizontal)
            .frame(width:353,height: 90)
            .overlay(RoundedRectangle(cornerRadius: 12)
                .stroke(.yellow)
            )
            HStack(spacing: 30){
                Image("language")
                Text("Language Setting")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing: 30){
                Image("QuestionMark")
                Text("Help & Supert")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing: 30){
                Image("language")
                Text("FAQs")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            
            HStack(spacing: 30){
                Image("file")
                Text("Language Setting")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing: 30){
                Image("verified")
                Text("Privicy Policy")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing: 30){
                Image("law")
                Text("Legality")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing: 30){
                Image("logout")
                Text("Log Out")
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
            .padding(.top,20)
            Divider()
                .padding(.horizontal)
            HStack(spacing:30){
                Image("youtube")
                
                Image("instagram")
                Image("twitter")
            }
            .padding(40)
        }
        .navigationTitle("My Profile")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $isEditProfile){
            EditProfileView()
        }
    //}
    }
}

#Preview {
    MyProfileView()
}
