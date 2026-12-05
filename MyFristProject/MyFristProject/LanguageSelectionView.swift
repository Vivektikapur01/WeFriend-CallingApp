//
//  LanguageSelectionView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 23/10/26.
//

import SwiftUI

struct LanguageSelectionView: View {
    @State private var nextView = false
    let languageDictionary: [String:String] = [
        "Hindi":"h", "English":"e", "Bengali":"B",
        "Marathi":"M", "Telgu":"t", "Tamil":"Ta",
        "Gujarati":"g","Kannada":"k","Odia":"O",
        "Malayalam":"Mal","Punjabi":"p","Assamese":"a"
    ]
    var sortedLanguages:[(english: String,nativ:String)]{
        languageDictionary.map{($0.key,$0.value)}.sorted{$0.english<$1.english}
    }
    @State private var selectedLanguage: String? = nil
    private let columns:[GridItem] = Array(repeating: GridItem(.flexible(),spacing: 12),count: 3)
    private let peimsryYellow = Color(red:236/255,green: 175/255,blue: 49/255)
    private let unselectedCardBackground = Color(red:245/255,green: 245/255,blue: 245/255)
    var body: some View {
       // NavigationStack{
        if nextView{
            ConnectTabsView()
        }else{
            VStack{
                VStack(alignment: .leading,spacing:0){
                    Text("Choose the language\nyou wish to speak in!")
                        .font(.system(size:24,weight: .bold))
                        .lineSpacing(2)
                    Text("Choose one language")
                        .font(.title)
                }
                .padding(.horizontal,20)
                .padding(.top,20)
                
                ScrollView(showsIndicators: false){
                    LazyVGrid(columns: columns,spacing: 12){
                        ForEach(sortedLanguages, id: \.english){ item in
                            let isSelected = (selectedLanguage == item.english)
                            LanguageCard(
                                nativeName: item.nativ,
                                englishName: item.english,
                                isSelected: isSelected,
                                selectedColor: peimsryYellow,
                                unselectedColor: unselectedCardBackground
                            ){
                                toggleSelection(for: item.english)
                            }
                            
                        }
                    }
                    .padding(.horizontal,20)
                }
                Spacer()
                Button(action:{
                    if let selected = selectedLanguage{/*print("Seclected language: \(selected)")*/
                        nextView = true
                    }
                }){
                    Text("Submit")
                        .font(.title2)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(selectedLanguage == nil ? peimsryYellow.opacity(0.4):peimsryYellow)
                        .cornerRadius(24)
                }
                .disabled(selectedLanguage == nil)
                .padding(.horizontal,20)
                .padding(.bottom,20)
            }
            .background(Color.white.ignoresSafeArea())
        }
//            .navigationDestination(isPresented: $nextView){
//                //weFrndCoinView()
//                ConnectTabsView()
//            }
//        }
    }
    private func toggleSelection(for languageKey: String){
        if selectedLanguage == languageKey{
            selectedLanguage = nil
        }else{
            selectedLanguage = languageKey
        }
    }
}
    struct LanguageCard: View{
        let nativeName: String
        let englishName: String
        let isSelected: Bool
        let selectedColor: Color
        let unselectedColor: Color
        let action: () -> Void
        var body: some View{
            Button(action: action){
                VStack(spacing: 4){
                    Text(nativeName)
                        .font(.title3)
                    Text(englishName)
                    
                }
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(isSelected ? selectedColor : unselectedColor)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? selectedColor : Color.gray.opacity(0.15),lineWidth: 1)
                )
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
    


#Preview {
    LanguageSelectionView()
}
