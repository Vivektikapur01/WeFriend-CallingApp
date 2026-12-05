//
//  SwiftUIView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 07/11/26.
//

import SwiftUI

struct EditProfileView: View {
    @State private var name = ""
    @State private var DOB = ""
    var body: some View {
        VStack{
//            HStack{
//                Button(action:{}){
//                    Image(systemName: "chevron.left")
//                        .font(.title)
//                        .foregroundColor(.black)
//                }
//                Spacer()
//                Text("Edit Profile")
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
            Image("CallBoy")
                .resizable()
                .scaledToFit()
                .frame(width:120,height: 120)
                .overlay(RoundedRectangle(cornerRadius: 100)
                    .stroke(.yellow,lineWidth: 5)
            )
                .padding()
            Text("Change Avatar")
                .foregroundColor(.yellow)
            VStack(alignment: .leading){
                Text("Your nick name")
                    .font(.title3)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top)
                TextField("",text: $name)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .overlay(RoundedRectangle(cornerRadius: 12)
                        .stroke(.gray)
                    )
                    .padding(.horizontal)
    
                    Text("Your birthday")
                    .font(.title3)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top)
                HStack(spacing: 20){
                    TextField("",text: $name)
                        .frame(width: 80,height: 60)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.gray)
                        )
                    TextField("",text: $name)
                        .frame(width: 90,height: 60)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.gray)
                        )
                    TextField("",text: $name)
                        .frame(width: 150,height: 60)
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(.gray)
                        )
                }
                .padding(.horizontal)
                Text("Email Address")
                    .font(.title3)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top)
                TextField("",text: $name)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .overlay(RoundedRectangle(cornerRadius: 12)
                        .stroke(.gray)
                    )
                    .padding(.horizontal)
                
            }
            Button(action:{}){
                Text("Save changes")
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(.yellow)
            .cornerRadius(24)
            .padding(.horizontal,30)
            .padding(.top,40)
        }
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    EditProfileView()
}
