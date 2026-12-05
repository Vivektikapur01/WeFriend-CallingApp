import SwiftUI
import Playgrounds


struct ContentView: View {
    @State private var isSelected = false
    @State private var selectedTab = 0
    @State private var isOtp = false
    //new
    @State private var mobileNo = ""
    var body: some View {
        //NavigationStack{
        if isSelected{
            IntroView()
        }else{
            
            ZStack(alignment: .bottom){
                TabView{
                    tab1View()
                    Tab2View()
                    Tab3View()
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                VStack{
                    TabView(selection: $selectedTab){
                        Let_sGoView(onLetsGo:{
                            withAnimation{
                                selectedTab = 1
                            }
                        })
                        .frame(maxWidth:.infinity)
                        .frame(height: 300)
                        .background(.white)
                        .cornerRadius(20)
                        .tag(0)
                        //OtpView(onGetOtp: {
                        //   withAnimation{selectedTab //= 2}
                        // })
                        MobileNumberView(onGetOtp: { number in
                            
                            mobileNo = number
                            
                            withAnimation {
                                selectedTab = 2
                            }
                        })
                        .frame(maxWidth:.infinity)
                        .frame(height: 551)
                        .background(.white)
                        .cornerRadius(20)
                        .tag(1)
                        OtpView(isSelected: $isSelected,mobileNo: mobileNo)
                            .frame(maxWidth:.infinity)
                            .frame(height: 551)
                            .background(.white)
                            .cornerRadius(20)
                            .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .frame(height:selectedTab == 0 ? 300 : 551)
                    .highPriorityGesture(DragGesture())
                }
            }
        }
        
//            .navigationDestination(isPresented: $isOtp){
//                IntroView()
//            }
//
//        }
    }
}
#Preview {
    ContentView()
}


