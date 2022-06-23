//
//  RespiratoryView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/22.
//

import SwiftUI

struct RespiratoryView: View {
  
  
  var body: some View {
    TimelineView(.periodic(from: .now, by: 0.25)) { timeline in
      VStack(spacing: 0) {
        Spacer()
        RPMView()
        BlobView(date: timeline.date)
      }
    }.ignoresSafeArea()
    
  }
}


enum RespiratoryPhase {
  case inhale
  case exhale
  case suspend
}

struct BlobView: View {
  
  let date:Date
  
  @State var width: CGFloat = 20
  @State var phase: RespiratoryPhase = .inhale
  
  var body: some View {
    VStack
    {
      Ellipse()
        .stroke(.blue, lineWidth: 15)
        .frame(width: width, height: width, alignment: .center)
        .onChange(of: date, perform: { _ in
          withAnimation(.linear(duration: 0.5)){
            width += phase == .inhale ? 40 : phase == .exhale ? -40 : 0}
          phase = width > 1.4 * UIScreen.main.bounds.width ? .exhale : width < 300 ? .inhale : phase
        })
        
    }
    .frame(width: UIScreen.main.bounds.width, height: 0.6 * UIScreen.main.bounds.width, alignment: .center)
    .offset(x: 0, y: 0.6 * UIScreen.main.bounds.width)
//    .background(.gray)

  }
}

struct RPMView: View {
  var body: some View {
    VStack(spacing:8) {
      HStack(spacing: 4) {
        Image(systemName: "airpodspro")
          .font(.system(size: 12, weight: .regular, design: .default))
        Text("AirPods Pro 已连接")
          .font(.system(.footnote))
          
      }
      .foregroundColor(.gray)
      Text("13")
        .font(.system(size: 36, weight: .bold, design: .rounded))
        .foregroundColor(.blue)
      Text("每分钟呼吸")
        .foregroundColor(.blue)
    }.offset(x: 0, y: 180)
  }
}


struct RespiratoryView_Previews: PreviewProvider {
  static var previews: some View {
    RespiratoryView()
  }
}
