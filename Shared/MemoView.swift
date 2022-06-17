//
//  FlashCardView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

enum CardState {
  case suspend
  case solved
  case waiting
}

class FlashCard: Identifiable{
  
  
  let frontContent: String
  let backContent: String
  var cardState: CardState
  var index: Int
  
  init(frontContent: String, backContent: String, index: Int, cardState: CardState) {
    self.frontContent = frontContent
    self.backContent = backContent
    self.index = index
    self.cardState = cardState
  }
}

// UI 测试数据




struct MemoView: View {
  
  @Environment(\.presentationMode) var presentationMode
  
  
  
  @State var cards: [FlashCard] = {
    var buffer: [FlashCard] = []
    for i in 0..<25 {
      buffer.append(FlashCard(frontContent: "正面\(i) 😄", backContent: "反面\(i) 😅", index: i, cardState: .waiting))
    }
    return buffer
  }()
  
  
  var body: some View {
    ZStack {
      
      // 背景颜色
      Color(red: 0.95, green: 0.95, blue: 0.95).ignoresSafeArea()
      
      // 卡片堆叠区域
      VStack {
        HStack {
          Button("退出") {
            presentationMode.wrappedValue.dismiss()
          }
          Spacer()
        }.padding(24)
        Spacer()
        CardStackView()
      }
      
      // 滑动手势指示
      
      
    }
    .navigationBarBackButtonHidden(true)
    
  }
  
  
  
}

struct FlashCardView_Previews: PreviewProvider {
  static var previews: some View {
    MemoView()
  }
}

