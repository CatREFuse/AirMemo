//
//  ButtonStyle.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/30.
//

import Foundation
import SwiftUI

enum ButtonSize: CGFloat {
  case large = 12
  case regular = 8
  case small = 6
}

struct ButtonStyleModifier: ViewModifier {
  
  var size: ButtonSize
  
  func body(content: Content) -> some View {
    content
      .padding(size.rawValue)
      .font(.system(size: 12, weight: .medium))
      .background(Color("Sky500"))
      .foregroundColor(.white)
      .cornerRadius(2)
  }
}

extension View {
  func buttonStyle(size: ButtonSize) -> some View {
    self.modifier(ButtonStyleModifier(size: size))
  }
}


struct ButtonStyle_Preview: PreviewProvider {
  static var previews: some View {
    Button("测试", action: {})
      .buttonStyle(size: .large)
  }
}
