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

class FlashCard: Identifiable {
  let frontContent: String
  let backContent: String
  var cardState: CardState
  var id: Int
  
  init(frontContent: String, backContent: String, id: Int, cardState: CardState) {
    self.frontContent = frontContent
    self.backContent = backContent
    self.id = id
    self.cardState = cardState
  }
}

// UI 测试数据




struct FlashCardView: View {
  
  @State var dragTransition = (x: 0 as CGFloat, y: 0 as CGFloat)
  
  @State var cards: [FlashCard] = {
    var buffer: [FlashCard] = []
    for i in 0..<25 {
      buffer.append(FlashCard(frontContent: "正面\(i)", backContent: "反面\(i)", id: i, cardState: .waiting))
    }
    return buffer
  }()
  
  @State var currentIndex: Int = 0  // 当前的卡片 index
  
  @State var isSelecting: Bool = false
  
  @State var isSwitching: Bool = false
  
  private let sensitivity: CGFloat = 100
  
  var drag: some Gesture {
    DragGesture()
      .onChanged { drag in
        
        self.isSwitching = false
        
        withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.6, blendDuration: 0.5))  {
          dragTransition.x = drag.translation.width
          dragTransition.y = drag.translation.height
          
        }
        
        if abs(self.dragTransition.x) >= self.sensitivity   && self.isSelecting == false {
          Vibration.light.vibrate()
        }
        
        self.isSelecting = abs(dragTransition.x) <= self.sensitivity  ? false : true
      }
      .onEnded {
        drag in
        
        
        if (dragTransition.x > self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .suspend
          currentIndex += 1
          
        }
        
        if (dragTransition.x < -self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .solved
          currentIndex += 1
        }
        
        dragTransition.x = 0
        dragTransition.y = 0
        
        
        self.isSelecting = false
      }
  }
  
  var body: some View {
    ZStack {
      
      // 背景颜色
      Color(red: 0.95, green: 0.95, blue: 0.95).ignoresSafeArea()
      
      // 卡片堆叠区域
      VStack {
        Text(String(self.currentIndex))
        ZStack {
          ForEach(self.cards.reversed()){card in
            if card.id >= currentIndex - 1 && card.id <= currentIndex + 2
            {
              // -1：已经被划走的卡片，处于屏幕外
              // +0：当前展示卡片
              // +1：下一张卡片，旋转 4 度叠放在底部
              // +2：下两张卡片，旋转 8 度叠放在底部，不透明度为 0
              
              CardView(content: card.frontContent)
                .rotationEffect( {
                  if (card.id == self.currentIndex - 1) { return .degrees(-12) }
                  if (card.id == self.currentIndex) { return .degrees(self.dragTransition.x / 10)}
                  if (card.id == self.currentIndex + 1) { return .degrees(4)}
                  if (card.id == self.currentIndex + 2) { return .degrees(8) }
                  return .degrees(0)
                }() )
              
                .offset(x: {
                  if (card.id == self.currentIndex - 1) { return self.cards[card.id].cardState == .solved ? -450 : 450 }
                  if (card.id == self.currentIndex) { return self.dragTransition.x }
                  if (card.id == self.currentIndex + 1) { return 0 }
                  if (card.id == self.currentIndex + 2) { return 0 }
                  return 0
                }() , y: 0)
              
                .opacity(card.id == self.currentIndex + 2 ? 0 : 1)
                .animation(!self.isSwitching ? .spring(response: 0.25, dampingFraction: 0.5, blendDuration: 0.5) : .easeInOut(duration: 0.5), value: self.dragTransition.x)
              
              
            }
            
          }
        }
      }
      
      // 滑动手势指示
      
      
    }
    .gesture(drag)
  }
  
  
}

struct FlashCardView_Previews: PreviewProvider {
  static var previews: some View {
    FlashCardView()
  }
}

struct CardView: View {
  
  let content: String
  
  var body: some View {
    VStack {
      Text(self.content)
    }
    .padding(24)
    
    .frame(maxWidth: .infinity)
    .frame(height: 512)
    .background(Color.white)
    .cornerRadius(24)
    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color(.displayP3, red: 0, green: 0, blue: 0, opacity: 0.1), lineWidth: 0.5))
    .padding(24)
    .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 7.19, y: 1.88)
  }
}
