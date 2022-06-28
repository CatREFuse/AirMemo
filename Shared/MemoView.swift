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
  
  @State var dragTranstion = (x: 0 as CGFloat, y: 0 as CGFloat)
  
  
  var body: some View {
    ZStack {
      
      // 背景颜色
      Color("BgBase").ignoresSafeArea()
      
      // 呼吸指示区域
      RespiratoryView()
      
      // 卡片堆叠区域
      VStack {
        HStack {
          Button("退出") {
            presentationMode.wrappedValue.dismiss()
          }
          Spacer()
          MicView()
        }.padding(.horizontal, 24)
//        Spacer()
        CardStackView(onSelect: {_transtion in
          self.dragTranstion = _transtion
        })
      }
      
      // 滑动手势指示
      Circle()
        .foregroundColor(.green)
        .overlay {
          HStack {
            Spacer()
            Text("记住")
              .foregroundColor(.white)
              .font(.system(size: 16, weight: .bold, design: .default))
          }.padding()
            
        }
        .offset(x: -UIScreen.main.bounds.width - dragTranstion.x / 4, y: 0)
        .animation(.easeInOut(duration: 0.2), value: dragTranstion.x)
      
      Circle()
        .foregroundColor(.red)
        .overlay {
          HStack {
           
            Text("忘记")
              .foregroundColor(.white)
              .font(.system(size: 16, weight: .bold, design: .default))
            Spacer()
          }.padding()
            
        }
        .offset(x: UIScreen.main.bounds.width - dragTranstion.x / 4, y: 0)
        .animation(.easeInOut(duration: 0.2), value: dragTranstion.x)
      
      
    }
    .navigationBarBackButtonHidden(true)
    
  }
  
  
  
}

struct FlashCardView_Previews: PreviewProvider {
  static var previews: some View {
    Group {
      MemoView()
        .previewInterfaceOrientation(.portrait)
        .preferredColorScheme(.dark)
      MemoView()
        .previewInterfaceOrientation(.portrait)
        .preferredColorScheme(.light)
    }
  }
}

