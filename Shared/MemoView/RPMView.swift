//
//  RPMView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/27.
//

import SwiftUI
import Combine

enum RespiratoryPhase: String {
  case inhale
  case exhale
  case suspend
  
  var num: Int {
    switch self {
    case .inhale:
      return 1
    case .exhale:
      return -1
    case .suspend:
      return 0
    }
  }
}

struct RespiratoryRecord {
  var id = UUID()
  var index: Int
  var state: RespiratoryPhase
  var date: Date
}

struct RPMView: View {
  
  @Binding var respiratoryState: RespiratoryState
  
  @State var debugMode = false
  
  @StateObject var soundClassfier: SoundClassfier = SoundClassfier()
  
  @State var recordList: [RespiratoryRecord] = []
  @State var RPM = 0
  @State var color = Color("Sky500")
  @State var message = ""
  
  // 计时器，每 0.1s 记录一次当前呼吸状态
  let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
  @State var startTime = Date()
  
  @State var index = 0
  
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
        Group {
          Text(String(self.RPM))
            .font(.custom("Montserrat-Bold", size: 28))
          Text(respiratoryState.message)
            .onLongPressGesture(perform: { self.debugMode.toggle() })
            .id(respiratoryState.message)
            .transition(.opacity)
        }
        .foregroundColor(.white)
        .colorMultiply(color)
        
        if debugMode {
          SoundClassfierPlaygroundView()
          
          List {
            ForEach(recordList.reversed(), id: \.id) { record in
              HStack {
                Text("\(record.index)")
                Text(record.state.rawValue)
                Text("\(record.date.timeIntervalSince1970 - startTime.timeIntervalSince1970)")
              }
            }
            
          }
        }
        
      }
      
      
    }
    .onAppear {
      self.startTime = Date()
    }
    .onReceive(timer) { time in
      self.recordList.append(
        RespiratoryRecord(index: index, state: getPhase(from: soundClassfier.respiratoryPhase), date: time)
      )
      index += 1
      if index % 20 == 0 {
        RPM = calculateRPM(from: recordList)
      }
    }
    .onChange(of: RPM) { RPM in
      for item in RespiratoryState.allCases {
        if RPM <= item.rawValue {
          respiratoryState = item
          withAnimation(.linear(duration: 0.3)) {
            color = respiratoryState.color
            message = respiratoryState.message
          }
          break
        }
      }
      
    }
    
    
  }
  
  func getPhase(from str: String) -> RespiratoryPhase {
    // 从分类器的 String 中获得枚举值
    switch str {
    case "exhale": return .exhale
    case "inhale": return .inhale
    case "negative": return .suspend
    default: return .suspend
    }
  }
  
  func calculateRPM(from recordList: [RespiratoryRecord], debounce: Double = 0.5) -> Int {
    // 从记录中计算呼吸频率
    
    guard recordList.count >= 20 else { return 0 }
    
    let tolerance = Int(debounce / 0.1)
    
    // 消抖
    var list = recordList.map({ $0.state.num }).debounced(tolerance: tolerance)
    
    // 去除数组头部的 0
    while true {
      guard list.count > 0 else { return 0 }
      if list[0] == 0 { list.removeFirst() }
      else if list[0] != 0 { break }
    }
    
    // 将 0 并入 lead 方向的非 0 值
    var flag = list[0]
    for (index, num) in list.enumerated() {
      if num == 0 { list[index] = flag }
      else if num != 0 { flag = num }
    }
    
    // 差分
    var diffList = [] as [Int]
    for index in 0..<list.count - 1 {
      diffList.append(list[index] - list[index + 1])
    }
    
    // 反转差分数组
    diffList.reverse()
    
    // 寻找第一个非 0 差分值，并计算所有该差分值所在 index
    var refer: Int = 2
    var indexs: [Int] = []
    for item in diffList {
      if item != 0 {
        refer = item
        break
      }
    }
    for (index, item) in diffList.enumerated() {
      if item == refer {
        indexs.append(index)
      }
    }
    
    guard indexs.count >= 2 else { return 0 }
    
    // 计算头两个的差值
    let period = Double(indexs[1] - indexs[0]) * 0.1
    
    //    return Array(8...21).shuffled().first!
    
    return Int(60 / period)
    
  }
  
}

struct RPMView_Previews: PreviewProvider {
  static var previews: some View {
    RPMView(respiratoryState: .constant(.fit),debugMode: true)
  }
}


enum RespiratoryState: Int, CaseIterable {
  case peace = 10
  case fit = 12
  case faster = 16
  case excess = 100
  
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
    case .excess: return -220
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
  
  var message: String {
    switch self {
    case .peace:
      return "保持呼吸"
    case .fit:
      return "再慢些"
    case .faster:
      return "需要调整呼吸"
    case .excess:
      return "太快了，请调整呼吸后继续"
    }
  }
}
