//
//  CardShadowStyle.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/30.
//

import Foundation
import SwiftUI

struct CardShadowModifier: ViewModifier {
  func body(content: Content) -> some View {
    content
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.08), radius: 45, y: 15)
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 8, y: 2)
  }
}

extension View {
  func cardShadow() -> some View {
    self.modifier(CardShadowModifier())
  }
  func cardBottomShadow() -> some View {
    self.modifier(CardBottomShadowModifier())
  }
}

struct CardBottomShadowModifier: ViewModifier {
  func body(content: Content) -> some View {
    content
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 10, y: 4)
      
  }
}
