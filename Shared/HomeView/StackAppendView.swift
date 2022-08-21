//
//  StackAppendView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/16.
//

import SwiftUI
import CoreData

struct StackAppendView: View {
  
  @Environment(\.managedObjectContext) var viewContext
  
  @State var title = ""
  
  var onDismiss: () -> Void
  
  var body: some View {
    VStack {
      HStack {
        Text("添加新卡组")
          .textStyle(TextStyle.一级标题)
        Spacer()
      }
      .padding(.top, 24)
      TextEditorView(text: $title, placeholder: "请输入卡组名称")

      Button(action: {
        stackAppend()
        onDismiss()
        
      }) {
        Text("确定")
          .frame(maxWidth: .infinity)
          .padding()
          .background(Color("Sky500"))
          .foregroundColor(.white)
          .cornerRadius(4)
          .textStyle(TextStyle.三级标题)
          .opacity(title.isEmpty ? 0.5 : 1)
      }
      .disabled(title.isEmpty)
    }
    .padding(24)
    
  }
  
  func stackAppend(){
    let new = StackInHouse(context: viewContext)
    new.id = UUID()
    new.title = title
    new.update = Date()
    try? viewContext.save()
  }
}

struct StackAppendView_Previews: PreviewProvider {
  static var previews: some View {
    StackAppendView(onDismiss: {})
  }
}
