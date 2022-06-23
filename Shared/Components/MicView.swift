//
//  MicView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/21.
//

import SwiftUI

let numberOfSamples: Int = 1

struct MicView: View {
  
  @StateObject private var mic = MicrophoneMonitor(numberOfSamples: numberOfSamples)
  
  private func normalizeSoundLevel(level: Float) -> CGFloat {
    let level = max(0.2, CGFloat(level) + 50) / 2 // between 0.1 and 25
    
    return CGFloat(level * (300 / 25)) // scaled to max at 300 (our height of our bar)
  }
  
  var body: some View {

      HStack(spacing: 4) {
        ForEach(mic.soundSamples, id: \.self) { level in
          BarView(value: self.normalizeSoundLevel(level: level))
        }
      }
  }
}

struct MicView_Previews: PreviewProvider {
  static var previews: some View {
    MicView()
  }
}

struct BarView: View {
  var value: CGFloat
  
  var body: some View {
    VStack {
//      Text("\(value)")

      HStack(spacing: 4) {
        Image(systemName: "mic.fill").foregroundColor(.green)
        ForEach(1...10, id: \.self) { index in
          Rectangle()
            .foregroundColor(.green)
            .frame(width: 6, height: 16, alignment: .center)
            .cornerRadius(4)
            .opacity(index <= Int(value) / 20 ? 1 : 0.2)
        }
      }
      
//      ZStack {
//        RoundedRectangle(cornerRadius: 20)
//          .fill(LinearGradient(gradient: Gradient(colors: [.purple, .blue]),
//                               startPoint: .top,
//                               endPoint: .bottom))
//          .frame(width: (UIScreen.main.bounds.width - CGFloat(numberOfSamples) * 4) / CGFloat(numberOfSamples), height: value)
//      }
    }
  }
}
