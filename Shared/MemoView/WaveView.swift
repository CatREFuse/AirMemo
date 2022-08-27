//
//  WaveView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/26.
//

import SwiftUI

struct WaveView<S: ShapeStyle>: View {
  
  
  @State var phase = Double.random(in: 0...2 * .pi)
  var strength: Double = 120
  var wavelength: Double = 120
  var duration: Double = 24
  var mutationRate: Double = 1
  var fillContent: S
  
  var body: some View {
    
    WaveShape(strength: strength, wavelength: wavelength,mutationRate: mutationRate, phase: phase)
      .fill(fillContent)
      .onAppear {
        withAnimation(Animation.linear(duration: duration).repeatForever(autoreverses: false)) {
          self.phase = phase - .pi * 2
        }
      }
   
  }
}

struct WaveView_Previews: PreviewProvider {
  static var previews: some View {
    WaveView(duration: 1.0,fillContent: LinearGradient(gradient: Gradient(colors: [.blue, .white]), startPoint: .top, endPoint: .bottom))
  }
}

struct WaveShape: Shape, Animatable {
  
  var animatableData: Double {
    get { phase }
    set { self.phase = newValue }
  }
  
  var strength: Double
  var wavelength: Double
  var mutationRate: Double = 1
  var phase: Double
  
  
  func path(in rect: CGRect) -> Path {
    let path = UIBezierPath()
    
    let width = Double(rect.width)
    let height = Double(rect.height)
    let midWidth = width / 2
    let midHeight = height / 2
    
    //    let wavelength = width / frequency
    
    path.move(to: CGPoint(x: 0, y: height))
    
    for x in stride(from: 0, through: width, by: 1) {
      let distanceFromMidWidth = x - midWidth
      let normalDistance = 1 / midWidth * distanceFromMidWidth
      let curveIn2Order =  -(normalDistance * normalDistance) * mutationRate + 1
      
      let relativeX = x / wavelength
      let sine = sin(relativeX + phase)
      let y = curveIn2Order * strength * sine + midHeight
      
      path.addLine(to: CGPoint(x: x, y: y))
    }
    
    path.addLine(to: CGPoint(x: width, y: height))
    path.addLine(to: CGPoint(x: 0, y: height))
    
    return Path(path.cgPath)
  }
}
