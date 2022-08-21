//
//  TextStyle.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/27.
//

import Foundation
import SwiftUI

//enum TextStyle {
//  case 辅助标题(size: CGFloat = 16, weight: Font.Weight = .medium)
//  case 辅助(size: CGFloat = 12, weight: Font.Weight = .medium)
//  case 次小辅助(size: CGFloat = 10, weight: Font.Weight = .regular)
//
////  func font() -> (size: CGFloat, weight: Font.Weight) {
////    switch self {
////    case let .辅助标题(size, weight): return (size: size, weight: weight)
////    }
////  }
//
//  var font: (size: CGFloat, weight: Font.Weight) {
//    get {
//      switch self {
//      case let .辅助标题(size, weight): return (size: size, weight: weight)
//      case let .辅助(size, weight): return (size: size, weight: weight)
//      case let .次小辅助(size, weight): return (size: size, weight: weight)
//      }
//    }
//  }
//
//}

//typealias TextStyleContent = (size: CGFloat, weight: Font.Weight)

struct TextStyleContent {
  var size: CGFloat
  var weight: Font.Weight
}

class TextStyle {
  static var 一级标题 = TextStyleContent(size: 24, weight: .medium)
  static var 三级标题 = TextStyleContent(size: 17, weight: .medium)
  static var 辅助标题 = TextStyleContent(size: 16, weight: .medium)
  static var 辅助 = TextStyleContent(size: 12, weight: .medium)
  static var 次小辅助 = TextStyleContent(size: 10, weight: .regular)
  static var 正文辅助 = TextStyleContent(size: 14, weight: .regular)
  static var 最小辅助 = TextStyleContent(size: 10, weight: .regular)
}

struct TextStyleModifer: ViewModifier {
  
  var textStyle: TextStyleContent
  
  func body(content: Content) -> some View {
    content
      .font(.system(size: textStyle.size, weight: textStyle.weight , design: .default))
  }
}

struct TextColorModifier: ViewModifier {
  
  var colorName: String
  
  func body(content: Content) -> some View {
    content
      .foregroundColor(Color(colorName))
  }
}

extension View {
  
  func textStyle(_ style: TextStyleContent) -> some View {
    self.modifier(TextStyleModifer(textStyle: style))
  }
  
  func textColor(_ colorName: String) -> some View {
    self.modifier(TextColorModifier(colorName: colorName))
  }
}
