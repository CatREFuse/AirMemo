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
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 7.19, y: 1.88)
  }
}

extension View {
  func cardShadow() -> some View {
    self.modifier(CardShadowModifier())
  }
}
