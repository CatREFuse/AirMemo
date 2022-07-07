//
//  Vibration.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/16.
//

import SwiftUI

enum Vibration {
  case error
  case success
  case light
  case selection
  
  func vibrate() {
    switch self {
    case .error:
      UINotificationFeedbackGenerator().notificationOccurred(.error)
    case .success:
      UINotificationFeedbackGenerator().notificationOccurred(.success)
    case .light:
      UIImpactFeedbackGenerator(style: .light).impactOccurred()
    case .selection:
      UISelectionFeedbackGenerator().selectionChanged()
    }
  }
}
