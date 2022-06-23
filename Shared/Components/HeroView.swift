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
  [HeroItemOption("menucard", "卡组管理"),
   HeroItemOption("plus.viewfinder", "添加卡面"),
   HeroItemOption("lungs", "呼吸训练"),
   HeroItemOption("clock.arrow.circlepath", "数据报告")]

  
    var body: some View {
      HStack(alignment: .center){
        ForEach(heroItems) { item in
          HeroItemView(iconName: item.iconName, title: item.title)
            .frame(maxWidth: .infinity)
        }
      }
    }
}

struct HeroView_Previews: PreviewProvider {
    static var previews: some View {
        HeroView()
    }
}
