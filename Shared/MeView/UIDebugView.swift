//
//  UIDebugView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/21.
//

import SwiftUI
import AlertToast

struct UIDebugView: View {
  
  @State var showToast = false
  
  var body: some View {
    ScrollView {
      VStack {
        HStack(spacing: 16) {
          Button(action: { showToast = true }) {
            ToolItem()
          }
        }
      }
      .padding(16)
    }
    .navigationBarTitleDisplayMode(.inline)
    .navigationBarTitle(Text("UI 调试工具"))
    .background(Color("BgBase"))
    .toast(isPresenting: $showToast) {
      
      AlertToast(displayMode: .banner(.pop), type: .regular, title: "运行结束", style: .style(backgroundColor: Color("BgCard")))
      
    }
  }
}


struct UIDebugView_Previews: PreviewProvider {
  static var previews: some View {
    MeView()
  }
}
struct ToolItem: View {
  var iconName = "terminal-fill"
  var title = "调试工具"
  var body: some View {
    HStack {
      VStack(alignment: .leading) {
        Icon(iconName, size: .xlarge)
        Text(title).textStyle(TextStyle.三级标题)
        
      }
      Spacer()
    }
    .padding(16)
    .background(Color("BgCard"))
    .foregroundColor(Color("TextMain"))
    .cornerRadius(16)
    
  }
}
