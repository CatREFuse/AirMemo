//
//  HomeView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct HomeView: View {
  
  @State var showMemoView = false
  
  var body: some View {
    
      ScrollView {
        HStack (spacing: 0){
          Text("Air")
            .foregroundStyle(LinearGradient(
              gradient: Gradient(stops: [
          .init(color: Color(#colorLiteral(red: 0.47265625, green: 0.7316408157348633, blue: 0.9375, alpha: 1)), location: 0),
          .init(color: Color(#colorLiteral(red: 0.014513850212097168, green: 0.6653164625167847, blue: 0.8708333373069763, alpha: 1)), location: 1)]),
              startPoint: UnitPoint(x: 0.044943759289271634, y: 0.7134829978516906),
              endPoint: UnitPoint(x: 0.9719100800773834, y: 0.29213477392528686)))
          Text("Memo")
            .foregroundColor(Color("TextMain"))
          Spacer()
        }
        .padding(.horizontal,24)
        .padding(.vertical, 0)
          .font(.custom("Montserrat-Bold", size: 36))
        HeroView()
          .frame(maxWidth: .infinity)
          .padding(.horizontal ,16)
          .padding(.bottom, 16)
        HStack {
          Text("今日任务")
            .font(.system(size: 24, weight: .medium))
          Spacer()
          Text("完成所有任务后可打卡")
            .font(.system(.subheadline))
            .foregroundColor(.gray)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 8)
        
        
        
         
        TaskItemView()
          .onTapGesture {
            showMemoView = true
          }
          .fullScreenCover(isPresented: $showMemoView, content: MemoView.init)
        
        NavigationLink(destination: SoundClassfierPlaygroundView(), label: {
          HStack {
            Text("Sound Classfier Playground")
            Spacer()
          }.padding(24)
        })
          
      }
      
    }
  }


struct HomeView_Previews: PreviewProvider {
  static var previews: some View {
    HomeView()
  }
}
