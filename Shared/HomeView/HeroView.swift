//
//  HeroView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//
//  Hero 区

import SwiftUI

struct HeroView: View {
  
  @State private var heroItems: [HeroItemOption] =
  [HeroItemOption("bx-collection", "卡组管理"),
   HeroItemOption("bx-sticker", "添加卡面"),
   HeroItemOption("bx-infinite", "呼吸训练"),
   HeroItemOption("bx-history", "数据报告")]

  
    var body: some View {
      HStack(alignment: .center, spacing: 0){
        ForEach(heroItems) { item in
          HeroItemView(iconName: item.iconName, title: item.title)
          if item != heroItems.last { Spacer() }
        }
      }
    }
}

struct HeroView_Previews: PreviewProvider {
    static var previews: some View {
        HeroView()
    }
}
