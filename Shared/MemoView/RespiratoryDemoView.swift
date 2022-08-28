//
//  RespiratoryDemoView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//
//  ⚠️注意：本文件属于交互 Demo，并没有集成呼吸识别功能，集成呼吸识别功能的版本为 RespiratoryView.swift.bak

import SwiftUI









struct RespiratoryDemoView: View {
  
  @Binding var respiratoryState: RespiratoryState
  @State var showGuide = false
  
  
  var body: some View {
    
    VStack(spacing: 0) {
      Spacer()
//      RPMView(respiratoryState: $respiratoryState)
      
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


