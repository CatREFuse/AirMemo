//
//  WaveSeaView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/26.
//

import SwiftUI




struct WaveSeaView: View {
  
//  @Binding var color: Color
  
  @State var color = Color(0xD4F6FF)
  
  @Binding var state: RespiratoryState
  
  var linearGradient: LinearGradient {
    LinearGradient(gradient: Gradient(colors: [.white, color]), startPoint: .top, endPoint: .bottom)
  }
  
  @State var hueAngle: Double = 0
  @State var saturation: Double = 1
  
//  @Binding var linearGradient: LinearGradient


  var body: some View {
    let duration = state.duration
    ZStack {
      Rectangle().foregroundColor(.white)
        .colorMultiply(color)
        .ignoresSafeArea()
      WaveView(strength: 50, wavelength: 50, duration: duration, mutationRate: 5, fillContent: linearGradient)
        .offset(y: -160)
        .opacity(0.9)
        .blur(radius: 1)
      WaveView(strength: 25, wavelength: 75, duration: duration, mutationRate: 5, fillContent: linearGradient)
        .offset(y: -130)
        .opacity(0.9)
        .blur(radius: 1)
      
      //        MaskView(anmationBool: true).offset(y: -60)
      //          .opacity(0.5)
      
      WaveView(strength: 175, wavelength: 150, duration: 0.66 * duration, mutationRate: 2.5, fillContent: linearGradient)
      WaveView(strength: 75, wavelength: 175, duration: 0.66 * duration, mutationRate: 1.2, fillContent: linearGradient)
      WaveView(strength: 100, wavelength: 200, duration: 0.66 * duration, mutationRate: 0.8, fillContent: linearGradient)
        .blur(radius: 64)
        .offset(y: 75)
      WaveView(strength: 80, wavelength: 260, duration: 0.5 * duration, mutationRate: 1, fillContent: linearGradient)
        .blur(radius: 64)
        .offset(y: 100)
      
      
//      MaskView(color: $color,anmationBool: false).offset(y: 60)
      
      WaveView(strength: 120, wavelength: 360, duration: 0.4 * duration, mutationRate: 0.2, fillContent: LinearGradient(gradient: Gradient(colors: [.white.opacity(0.9), .white.opacity(0.4)]), startPoint: .trailing, endPoint: .leading))
        .offset(y: 230)
        .blur(radius: 2)
      
      
      
    }
    .hueRotation(.degrees(hueAngle))
//    .hueRotation(.degrees(-198))
//    .saturation(saturation)
   
    .drawingGroup()
    .ignoresSafeArea()
    .onChange(of: state) { state in
      withAnimation(.linear(duration: 0.5)) {
        hueAngle = state.hue
        saturation = state == .excess ? 8 : 1
      }
    }
    
  }
}

struct MaskView: View {
  @Binding var color: Color
  @State var anmationBool: Bool
  var body: some View {
    HStack {
      if anmationBool {
        Spacer()
      }
      RoundedRectangle(cornerRadius: 120)
        .fill(color)
        .blur(radius: 48)
        .frame(width: 240, height: 240)
        .opacity(0.3)
        .onAppear {
          withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
            self.anmationBool.toggle()
          }
        }
      if !anmationBool {
        Spacer()
      }
    }
  }
}


struct WaveSeaView_Previews: PreviewProvider {
  static var previews: some View {
    WaveSeaView(state: .constant(RespiratoryState.excess))
  }
}
