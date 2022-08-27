//
//  RespiratoryDemoView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//
//  ⚠️注意：本文件属于交互 Demo，并没有集成呼吸识别功能，集成呼吸识别功能的版本为 RespiratoryView.swift.bak

import SwiftUI


enum RespiratoryPhase {
  case inhale
  case exhale
  case suspend
  
}




enum RespiratoryState: Int {
  case peace = 8
  case fit = 10
  case faster = 15
  case excess = 18
  
  var color: Color {
      switch self {
      case .peace: return Color("Sky500")
      case .fit: return Color.green
      case .faster: return Color.orange
      case .excess: return Color.red
      }
  }
  
  var hue: Double {
    switch self {
    case .peace: return 0
    case .fit: return -60
    case .faster: return -160
    case .excess: return -200
    }
  }
  
  var duration: Double {
    switch self {
    case .peace:
      return 24
    case .fit:
      return 20
    case .faster:
      return 16
    case .excess:
      return 12
    }
  }
}

struct RespiratoryDemoView: View {
  
  @Binding var respiratoryState: RespiratoryState
  @State var showGuide = false
  
  var body: some View {
    
    ZStack {
      VStack(spacing: 0) {
        Spacer()
//        BlobDemoView(respiratoryState: $respiratoryState)
      }.ignoresSafeArea()
      VStack(spacing: 0) {
        Spacer()
        RPMView(respiratoryState: $respiratoryState)
          
        if respiratoryState == .excess {
          Button(action: {self.showGuide = true}, label: {
            Text("呼吸引导")
            Icon("arrow-right-line", size: .large)
          })
          .padding()
          .background(.regularMaterial)
          .cornerRadius(8)
          .textColor("TextMain")
          .fullScreenCover(isPresented: $showGuide, content: {
            GuideView(onDismiss: { self.showGuide = false })
        })
        }
      
        
      }
    }
  }
}

struct RespiratoryDemoView_Previews: PreviewProvider {
  static var previews: some View {
    RespiratoryDemoView(respiratoryState: .constant(.faster))
  }
}


//struct BlobDemoView: View {
//  
//  
//  @State var width: CGFloat = 300
//  @State var phase: RespiratoryPhase = .inhale
//  
//  @Binding var respiratoryState: RespiratoryState
//  
//  var body: some View {
//    VStack
//    {
//      // 展示页
//      switch respiratoryState {
//      case .fit:
//        
//        Blob(fillColor: .clear,strokeColor: RespiratoryState.fit.color, strokeWidth: 12, minGrowth: 8, edges: 12)
//          .frame(width: width, height: width, alignment: .center)
//          .onAppear {
//            self.width = 300
//            withAnimation(.easeInOut(duration: Double(60 / RespiratoryState.fit.rawValue / 2)).repeatForever()) {
//              self.width = 700
//            }
//          }
//      case .faster:
//        Blob(fillColor: .clear,strokeColor: RespiratoryState.faster.color.opacity(0.4), strokeWidth: 12, minGrowth: 8, edges: 12)
//          .frame(width: width, height: width, alignment: .center)
//          .onAppear {
//            self.width = 300
//            withAnimation(.easeInOut(duration: Double(60 / RespiratoryState.faster.rawValue / 2)).repeatForever()) {
//              self.width = 700
//            }
//          }
//      case .excess:
//        Blob(fillColor: .clear,strokeColor: RespiratoryState.excess.color, strokeWidth: 12, minGrowth: 8, edges: 12)
//          .frame(width: width, height: width, alignment: .center)
//          .onAppear {
//            self.width = 300
//            withAnimation(.easeInOut(duration: Double(60 / RespiratoryState.excess.rawValue / 2)).repeatForever()) {
//              self.width = 700
//            }
//          }
//      }
//      
//      
//    }
//    .frame(width: UIScreen.main.bounds.width, height: 0.6 * UIScreen.main.bounds.width, alignment: .center)
//    .offset(x: 0, y: 0.6 * UIScreen.main.bounds.width)
//    
//  }
//}

struct RPMView: View {
  
  @Binding var respiratoryState: RespiratoryState
  
  @State var debugMode = false
  
  var body: some View {
    
    VStack(spacing:8) {
      HStack(spacing: 4) {
        Image(systemName: "airpodspro")
          .font(.system(size: 12, weight: .regular, design: .default))
        Text("AirPods Pro 已连接")
          .font(.system(.footnote))
        
      }
      .foregroundColor(Color("TextTertiary"))
      
      VStack {
        Text(String(self.respiratoryState.rawValue))
          .font(.system(size: 36, weight: .bold, design: .rounded))
        Text(respiratoryState == .fit ? "每分钟呼吸" : respiratoryState == .faster ? "呼吸频率较高，请放慢呼吸" : "呼吸频率过高，请调整呼吸后继续")
          .onLongPressGesture(perform: { self.debugMode.toggle() })
        
        
        
        Spacer().frame(height: 24)
        
        if debugMode {
          SoundClassfierPlaygroundView()
          
        }
        
      }
      .foregroundColor(self.respiratoryState.color)
      
      
      
    }
    
    
    
  }
}
