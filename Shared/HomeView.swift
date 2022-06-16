//
//  HomeView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct HomeView: View {
  
  
  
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
        
        
          NavigationLink(destination: FlashCardView()){
            TaskItemView()
          }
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
