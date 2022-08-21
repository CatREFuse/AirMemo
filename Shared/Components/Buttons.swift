//
//  ButtonView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/18.
//

import SwiftUI

struct ButtonBottom<Content: View>: View {
  
  var action: () -> Void
  var label: () -> Content
  
    var body: some View {
      Button(action: action) {
        label()
          .frame(maxWidth: .infinity)
          .padding()
          .background(Color("Sky500"))
          .foregroundColor(.white)
          .cornerRadius(4)
          .textStyle(TextStyle.三级标题)
      }
    }
}

struct ButtonView_Previews: PreviewProvider {
    static var previews: some View {
      ButtonBottom(action: {}) { Text("确定") }
    }
}
