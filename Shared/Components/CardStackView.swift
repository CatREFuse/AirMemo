//
//  CardStackView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/16.
//

import SwiftUI

struct CardStackView: View {
  
  
  @State var cards: [FlashCard] = {
    var buffer: [FlashCard] = []
    for i in 0..<25 {
      buffer.append(FlashCard(frontContent: "正面\(i) 😄", backContent: "反面\(i) 😅", index: i, cardState: .waiting))
    }
    return buffer
  }()
  
  @State var dragTransition = (x: 0 as CGFloat, y: 0 as CGFloat)
  
  @State var currentIndex: Int = 0  // 当前的卡片 index
  
  @State var isSelecting: Bool = false
  
  @State var isSwitching: Bool = false
  
  @State var isFlipped: Bool = false
  
  private let sensitivity: CGFloat = 100
  
  @State var cardRotation = 0 as Double
  @State var contentRotation = 0 as Double
  
  func flipCard() {
    
    self.isFlipped.toggle()
    
    withAnimation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.25)) {
      cardRotation += 180
    }
    
    withAnimation(.linear(duration: 0.00001).delay(0.16)) {
      contentRotation += 179.9
    }
    
  }
  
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
          self.isFlipped = false
          self.cardRotation = 0
          
        }
        
        if (dragTransition.x < -self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .solved
          currentIndex += 1
          self.isFlipped = false
          self.cardRotation = 0
        }
        
        dragTransition.x = 0
        dragTransition.y = 0
        
        
        self.isSelecting = false
      }
  }
  
  var body: some View {
    VStack {
      
      ZStack {
        ForEach(self.cards.reversed(), id: \.index){card in
          if card.index >= currentIndex - 1 && card.index <= currentIndex + 2
          {
            // -1：已经被划走的卡片，处于屏幕外
            // +0：当前展示卡片
            // +1：下一张卡片，旋转 4 度叠放在底部
            // +2：下两张卡片，旋转 8 度叠放在底部，不透明度为 0
            
            CardView(content: !self.isFlipped ? card.frontContent : card.backContent, contentRoation: $contentRotation)
              .rotationEffect( {
                if (card.index == self.currentIndex - 1) { return .degrees(-12) }
                if (card.index == self.currentIndex) { return .degrees(self.dragTransition.x / 15)}
                if (card.index == self.currentIndex + 1) { return .degrees(4)}
                if (card.index == self.currentIndex + 2) { return .degrees(8) }
                return .degrees(0)
              }() )
            
              .offset(x: {
                if (card.index == self.currentIndex - 1) { return self.cards[card.index].cardState == .solved ? -600 : 600 }
                if (card.index == self.currentIndex) { return self.dragTransition.x }
                if (card.index == self.currentIndex + 1) { return 0 }
                if (card.index == self.currentIndex + 2) { return 0 }
                return 0
              }() , y: 0)
            
              .opacity(card.index == self.currentIndex + 2 ? 0 : 1)
              .animation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25), value: self.currentIndex)
              .animation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25), value: self.dragTransition.x)
              .gesture(drag)
              .onTapGesture {
                if card.index == currentIndex {
                  self.flipCard()
                }
              }
              .rotation3DEffect(card.index == currentIndex ? .degrees(self.cardRotation) : .degrees(0), axis: (x: 0, y: 1, z: 0), perspective: 0.5)
              .animation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.25), value: self.cardRotation)
            
            
            
          }
          
        }
      }
      Spacer()
      Button(action: {
        self.isSwitching = true
        if self.currentIndex >= 1
        {
          self.currentIndex -= 1
          self.cards[currentIndex].cardState = .waiting
        }
        
      }) {
        Text("撤回")
      }
    }
  }
}

struct CardStackView_Previews: PreviewProvider {
  static var previews: some View {
    CardStackView()
  }
}


struct CardView: View {
  
  var content: String
  
  @Binding var contentRoation: Double
  
  var body: some View {
    VStack {
      Text(self.content)
        .rotation3DEffect(.degrees(contentRoation), axis: (x: 0, y: 1, z: 0))
    }
    .padding(24)
    
    .frame(maxWidth: .infinity)
    .frame(height: 512)
    .background(Color.white)
    .cornerRadius(24)
    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color(.displayP3, red: 0, green: 0, blue: 0, opacity: 0.1), lineWidth: 0.5))
    .drawingGroup()
    .padding(24)
    .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 7.19, y: 1.88)
    
  }
}
