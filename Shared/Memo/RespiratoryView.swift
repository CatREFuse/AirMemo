//
//  RespiratoryView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/22.
//

import SwiftUI

struct RespiratoryView: View {
  
  @State var respiratoryArray: [Double] = []
  
  
  var body: some View {
    TimelineView(.periodic(from: .now, by: 0.1)) { timeline in
      ZStack {
        VStack(spacing: 0) {
          Spacer()
          BlobView(date: timeline.date)
        }.ignoresSafeArea()
        VStack(spacing: 0) {
          Spacer()
          RPMView()
//            .blendMode(.plusDarker)
            .foregroundColor(.blue)
        }
      }
      
    }
    
  }
}


enum RespiratoryPhase {
  case inhale
  case exhale
  case suspend
}

struct BlobView: View {
  
  let date:Date
  
  @State var width: CGFloat = 300
  @State var phase: RespiratoryPhase = .inhale
  @StateObject var soundClassfier: SoundClassfier = SoundClassfier()
  
  var body: some View {
    VStack
    {
      Ellipse()
        .stroke(.blue, lineWidth: 15)
        .frame(width: width, height: width, alignment: .center)
        .onChange(of: date, perform: { _ in
          withAnimation(.linear(duration: 0.1)){
            //            width += phase == .inhale ? 40 : phase == .exhale ? -40 : 0}
            //          phase = width > 1.4 * UIScreen.main.bounds.width ? .exhale : width < 300 ? .inhale : phase
            print(soundClassfier.respiratorySate)
            switch soundClassfier.respiratorySate {
            case "inhale": width += 20
            case "exhale": width -= 20
            case "negative": width += 0
            default: width += 0
            }
            width = width <= 300 ? 300 : width
            width = width >= 600 ? 600 : width
            print(width)
          }})
      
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
      .foregroundColor(Color("TextTertiary"))
      Text("13")
        .font(.system(size: 36, weight: .bold, design: .rounded))
      
      Text("每分钟呼吸")
              SoundClassfierPlaygroundView()
      
    }
    //    .offset(x: 0, y: 180)
  }
}


struct RespiratoryView_Previews: PreviewProvider {
  static var previews: some View {
    RespiratoryView()
    RespiratoryView().preferredColorScheme(.dark)
  }
}
