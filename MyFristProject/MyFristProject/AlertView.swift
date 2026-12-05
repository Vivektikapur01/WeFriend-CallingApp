//
//  AlertView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 27/10/26.
//

import SwiftUI

struct AlertView: View {
    @State private var isChecked = false
    var body: some View {
        VStack{
            Text("Alert!")
                .font(.largeTitle)
                .bold()
            Image("CCH")
            HStack{
                Button(action:{isChecked.toggle()
                }){
                    Image(systemName: isChecked ? "checkmark.square" : "square")
                        .font(.largeTitle)
                        .foregroundStyle(.black)
                        .cornerRadius(24)
                }
                Text("If I write/speak any bad word to any girl,\nI am liable for polic action")
                    .font(.title3)
            }
            .padding(.top,150)
            Text("If I write/speak any bad word to any girl,\nI am liable for polic action")
                .font(.title3)
                .padding()
                .padding(.leading,25)
            Button(action:{}){
                Text("I Agree")
                    .font(.title3)
                    .foregroundStyle(.black)
                
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            
            .background(isChecked ?  Color .green  :Color .green.opacity(0.5))
            .cornerRadius(24)
            .padding(.horizontal)
            .padding(.top,50)
        }
    }
}

#Preview {
    AlertView()
}
