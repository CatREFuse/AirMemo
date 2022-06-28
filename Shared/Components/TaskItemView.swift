//
//  TaskItemView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct TaskItemView: View {
  @State var title: String = "考研英语大纲 7000 词"
  @State var progress: Int = 0
  @State var maxProgress: Int = 25
  
  var body: some View {
    HStack {
      CardStackMiniView()
      VStack(alignment: .leading, spacing: 4) {
        Text(self.title)
          .font(.system(size: 18, weight: .medium))
        HStack(alignment: .firstTextBaseline, spacing: 0) {
          Text(String(self.progress))
            .font(.custom("Din Alternate", size: 20))
          Text("/" + String(self.maxProgress))
            .font(.custom("Din Alternate", size: 14))
            .foregroundColor(.gray)
        }
      }
      Spacer()
      Image(systemName: "arrow.forward")
        .font(.system(size: 20,weight: .medium))
    }.padding(.horizontal, 16)
  }
}

struct TaskItemView_Previews: PreviewProvider {
  static var previews: some View {
    TaskItemView()
  }
}
