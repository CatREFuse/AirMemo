//
//  HeroView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//
//  Hero 区

import SwiftUI

struct HeroView: View {
  
  @State var showGuide = false
  
  var body: some View {
    HStack(alignment: .center, spacing: 0){
      
      NavigationLink(destination: StackManagerView() ) {
        HeroItemView(iconName: "bx-collection", title: "卡组管理")
      }
      Spacer()
      HeroItemView(iconName: "bx-sticker", title: "添加卡面")
      Spacer()
      Button(action: { showGuide = true }) {
        HeroItemView(iconName: "bx-infinite", title: "呼吸训练")
          .fullScreenCover(isPresented: $showGuide) {
            GuideView(onDismiss: { showGuide = false })
          }
      }
      Spacer()
      HeroItemView(iconName: "bx-history", title: "数据报告")
    }
  }
}

struct HeroView_Previews: PreviewProvider {
  static var previews: some View {
    HeroView()
  }
}
