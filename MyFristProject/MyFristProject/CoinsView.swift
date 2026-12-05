//
//  SwiftUIView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 26/11/26.
//

import SwiftUI

struct CoinsView: View {
    var body: some View {
        VStack{
           // ScrollView{
             //   ForEach(1..<20){a in
            HStack{
                ZStack{
                    Circle()
                        .fill(Color.green)
                        .frame(width:40,height: 40)
                    Image(systemName: "checkmark")
                        .font(.title2)
                        .foregroundColor(.white)
                }.padding(.top,40)
                VStack(alignment: .leading){
                    Text("50 Coins credited")
                        .font(.title2)
                        .bold()
//                        .padding(.bottom,-10)
//                        .padding(.leading,-60)
                        .padding(.top,30)
                    Text("04,08,2025. 01:41 pm.Success")
                    Text(" Transaction Id :")
                }
                    .padding(.leading)
                    Spacer()
                    Text("25")
                        .font(.title2)
                        .bold()
                        
                
            }
            .padding(.horizontal)
            
                    HStack{
                        Image(systemName: "exclamationmark.circle.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.orange)
                        Text("50 Coins Panding")
                            .font(.title3)
                            .bold()
                        
                        Text("04,sep,2025")
                        Spacer()
                        Text("25")
                    }
              //  }//////////
           // }///////////
            .padding(.top)
            .padding(.horizontal)
        }
    }
}

#Preview {
    CoinsView()
}
