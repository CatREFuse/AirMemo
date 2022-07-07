//
//  HeroItemView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct HeroItemOption: Identifiable, Equatable {
  var id: String { title }
  
  var iconName: String
  var title: String
  
  init(_ iconName: String, _ title: String) {
    self.iconName = iconName
    self.title = title
  }
}

struct HeroItemView: View{
  
  var iconName: String
  var title: String
  var body: some View {
    VStack(spacing: 4){
//      Image(systemName: self.iconName)
      Image(iconName)
//        .font(.system(size: 64))
        .resizable()
        .renderingMode(.template)
        .foregroundColor(Color("TextMain"))
        .frame(width: 32, height: 32, alignment: .center)
      Text(self.title)
        .font(.system(.caption))
    }
  }
}

struct HeroItemView_Previews: PreviewProvider {
  static var previews: some View {
    HeroItemView(iconName: "bx-collection", title: "卡组")
  }
}
