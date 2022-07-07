//
//  CardTypeinMarkdownView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//

import SwiftUI
import Charts

struct CardTypeinMarkdownView: View {
  
  @State var text: String = ""
  
  var onDismiss: () -> Void
  
  init(onDismiss: @escaping () -> Void) {
    self.onDismiss = onDismiss
    UITextView.appearance().backgroundColor = .clear
  }
  
  
  var body: some View {
    
    
    NavigationView {
      ZStack {
        //      ScrollView {
        
        Color("BgBase").ignoresSafeArea()
        
        VStack {
          
          ZStack {
            
            if text.isEmpty {
              VStack {
                HStack {
                  Text("长按可选择扫描文本")
                    .offset(x: 6, y: 8)
                    .textColor("TextDisable")
                  Spacer()
                }
                Spacer()
              }
              .disabled(true)
            }
            
            TextEditor(text: $text)
              .background(.clear)
            
          }
          
          
          Spacer()
          Button("确定") {}
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color("Sky500"))
            .foregroundColor(.white)
            .cornerRadius(4)
            .textStyle(TextStyle.三级标题)
          
        }
        .padding(24)
        .navigationTitle("卡片录入")
        .accentColor(Color("Sky500"))
        
      }
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .navigationBarLeading) {
          Button("取消") {
            onDismiss()
          }
        }
      }
      
    }
  }
  //  }
}

struct CardTypeinMarkdownView_Previews: PreviewProvider {
  static var previews: some View {
    CardTypeinMarkdownView(onDismiss: {})
  }
}
