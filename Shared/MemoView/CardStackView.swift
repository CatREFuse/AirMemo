//
//  CardStackView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/16.
//
//  卡片堆叠视图

import SwiftUI



struct CardStackView: View {
  
  @State var cards: [FlashCard] = {
    var buffer: [FlashCard] = []
    for i in 0..<3 {
      buffer.append(FlashCard(frontContent:
"""
# mountain - \(i)

/ ˈmaʊntən /

## 提示

They continued along the flank of the mountain.
They continued along the flank of the mountain.


![](https://images.unsplash.com/25/peak.jpg?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8bW91dGFpbnxlbnwwfHwwfHw%3D&auto=format&fit=crop&w=900&q=60)
""",
                              backContent:
"""
# mountain - \(i)

/ ˈmaʊntən /

## 汉语释义

n.山，高山；许多，大量（a mountain/mountains of）；（食物的）过剩，积压
【名】 （Mountain）（英）芒廷（人名）
""",
                              index: i, cardState: .waiting))
    }
    return buffer
  }()
  
  @State var dragTransition: (x: CGFloat, y: CGFloat)  = (x: 0, y: 0) {
    didSet {
      if let onSelect = onSelect {
        onSelect(self.dragTransition)
      }
    }
  }
  @State var currentIndex: Int = 0  // 当前的卡片 index
  @State var isSelecting = false  // 是否进入卡片划走的阈值
  @State var isSwitching = false  // 卡片动画动画触发
  @State var isFlipped = false
//  @Binding var isFinished: Bool
  
  
  
  var onSelect:  ((_ :(x: CGFloat, y: CGFloat)) -> Void)?
  
  var onFinish: () -> Void = {}
  
  private let sensitivity: CGFloat = 50
  
  func handleNext(){
    withAnimation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25)) {
      currentIndex += 1
      if self.currentIndex == self.$cards.count {
//        self.isFinished = true
        self.onFinish()
      }
    }
  }
  
  
  var drag: some Gesture {
    
    DragGesture()
    
      .onChanged { drag in
        
        self.isSwitching = false
        dragTransition.x = drag.translation.width
        dragTransition.y = drag.translation.height
        
        if abs(self.dragTransition.x) >= self.sensitivity && self.isSelecting == false {
          Vibration.light.vibrate()
        }
        
        self.isSelecting = abs(dragTransition.x) <= self.sensitivity  ? false : true
      }
    
      .onEnded { drag in
        
        if (dragTransition.x > self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .suspend
          handleNext()
          self.isFlipped = false
        }
        
        if (dragTransition.x < -self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .solved
          handleNext()
          self.isFlipped = false
        }
        
        dragTransition.x = 0
        dragTransition.y = 0
        
        self.isSelecting = false
        
      }
    
  }
  
  var body: some View {
    VStack {
      
      ZStack {
        ForEach(self.cards.reversed(), id: \.index){
          card in
          if card.index >= currentIndex - 1 && card.index <= currentIndex + 2
          {
            // -1：已经被划走的卡片，处于屏幕外
            // +0：当前展示卡片
            // +1：下一张卡片，旋转 4 度叠放在底部
            // +2：下两张卡片，旋转 8 度叠放在底部，不透明度为 0
            
            CardView(card: card)
            //            Text("placeholder")
              .rotationEffect( {
                if (card.index == self.currentIndex - 1) { return .degrees(-12) }
                if (card.index == self.currentIndex) { return .degrees(self.dragTransition.x / 15)}
                if (card.index == self.currentIndex + 1) { return .degrees(4)}
                if (card.index == self.currentIndex + 2) { return .degrees(8) }
                return .degrees(0)
              }() )
            
              .offset(x: {
                if (card.index == self.currentIndex - 1) { return self.cards[card.index].cardState == .solved ? -1.2 * UIScreen.main.bounds.width : 1.2 * UIScreen.main.bounds.width  }
                if (card.index == self.currentIndex) { return self.dragTransition.x }
                if (card.index == self.currentIndex + 1) { return 0 }
                if (card.index == self.currentIndex + 2) { return 0 }
                return 0
              }() , y: 0)
            
              .opacity(card.index == self.currentIndex + 2 ? 0 : 1)
              .animation(.spring(response: self.isSwitching ? 0.75 : 0.2, dampingFraction: 0.6, blendDuration: 0.25), value: self.dragTransition.x)
              .gesture(drag)
            
            
          }
          
        }
      }
      
//      Button(action: {
//        Vibration.light.vibrate()
//        self.isSwitching = true
//        if self.currentIndex >= 1
//        {
//          withAnimation(.spring(response: 0.2, dampingFraction: 1, blendDuration: 1)) {
//            self.currentIndex -= 1
//          }
//          self.cards[currentIndex].cardState = .waiting
//        }
//
//      }) {
//        Text("撤回")
//      }
//
      Spacer()
    }
  }
}

struct CardStackView_Previews: PreviewProvider {
  
  static var previews: some View {
    CardStackView()
    CardStackView()
      .preferredColorScheme(.dark)
    
  }
}

