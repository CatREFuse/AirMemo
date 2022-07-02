//
//  TableItemView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/1.
//

import SwiftUI

struct TableItemView<Content: View>: View {
  
  var title: String
  var budget: (() -> Content)?
  var iconName: String = "arrow-right-line"
  
  var body: some View {
    HStack {
      Text(title)
        .textStyle(TextStyle.辅助标题)
        .foregroundColor(Color("TextMain"))
      if let budget = budget {
        budget()
      }
      Spacer()
      Image(iconName)
        .renderingMode(.template)
        .resizable()
        .frame(width: 24, height: 24, alignment: .center)
        .foregroundColor(Color("TextTertiary"))
    }
  }

}

extension TableItemView where Content == AnyView {
  init(title: String, iconName: String = "arrow-right-line") {
    self.title = title
    self.iconName = iconName
  }
}

struct TableItemView_Previews: PreviewProvider {
  static var previews: some View {
    VStack {
      TableItemView(title: "测试", iconName: "logout-circle-r-line")
      TableItemView(title: "测试", budget: {Text("小图标")})
    }
    
  }
}
