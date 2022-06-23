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
    NavigationView {
      ScrollView {
        HeroView()
          .frame(maxWidth: .infinity)
          .padding(16.0)
        HStack {
          Text("今日任务")
            .font(.system(size: 24, weight: .medium))
          Spacer()
          Text("完成所有任务后可打卡")
            .font(.system(.subheadline))
            .foregroundColor(.gray)
        }
        .padding(16)
        
        
         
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
      .navigationTitle("AirMemo")
    }
  }
}

struct HomeView_Previews: PreviewProvider {
  static var previews: some View {
    HomeView()
  }
}
