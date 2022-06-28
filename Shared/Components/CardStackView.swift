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
    for i in 0..<25 {
      buffer.append(FlashCard(frontContent: "正面\(i) 😄", backContent: "反面\(i) 😅", index: i, cardState: .waiting))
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
  
  var onSelect:  ((_ :(x: CGFloat, y: CGFloat)) -> Void)?
  
  
  @State var currentIndex: Int = 0  // 当前的卡片 index
  
  @State var isSelecting: Bool = false
  
  @State var isSwitching: Bool = false
  
  @State var isFlipped: Bool = false
  
  private let sensitivity: CGFloat = 100
  
  var drag: some Gesture {
    DragGesture()
      .onChanged { drag in
        
        self.isSwitching = false
        
        withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.6, blendDuration: 0.5))  {
          dragTransition.x = drag.translation.width
          dragTransition.y = drag.translation.height
          
        }
        
        if abs(self.dragTransition.x) >= self.sensitivity && self.isSelecting == false {
          Vibration.light.vibrate()
          
        }
        
        self.isSelecting = abs(dragTransition.x) <= self.sensitivity  ? false : true
      }
      .onEnded {
        drag in
        
        
        
        if (dragTransition.x > self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .suspend
          withAnimation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25)) {
            currentIndex += 1
          }
          self.isFlipped = false
          
        }
        
        if (dragTransition.x < -self.sensitivity) {
          self.isSwitching = true
          self.cards[self.currentIndex].cardState = .solved
          withAnimation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25)) {
            currentIndex += 1
          }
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
            
            CardView(frontContent:
                      card.frontContent
                     ,
                     backContent:
                      card.backContent
            )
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
      //      Spacer()
      Button(action: {
        Vibration.light.vibrate()
        self.isSwitching = true
        if self.currentIndex >= 1
        {
          withAnimation(.spring(response: 0.2, dampingFraction: 1, blendDuration: 1)) {
            self.currentIndex -= 1
          }
          self.cards[currentIndex].cardState = .waiting
        }
        
      }) {
        Text("撤回")
      }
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


struct CardView: View {
  
  func flipCard() {
    
    withAnimation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.25)) {
      self.flipToggle.toggle()
    }
    
  }
  
  
//  var frontContent: (Data.Element) -> Content
//  var backContent: (Data.Element) -> Content
  
  var frontContent: String
  var backContent: String
  
  @State var cardFlipped = true
  
  @State var flipToggle = false
  
  
  var body: some View {
    VStack {
      if cardFlipped {
        Text(backContent)
          .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
      } else {
        Text(frontContent)
      }
      
      
    }
    .padding(24)
    .frame(maxWidth: .infinity)
    .frame(height: 512)
    .background(Color("BgOverlay"))
    .cornerRadius(24)
    
    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("BgOverlay"), lineWidth: 1.5))
    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("TextDisable"), lineWidth: 0.5))
    
    .padding(24)
    .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 7.19, y: 1.88)
    
    .modifier(FlipEffect(flipped: $cardFlipped, angle: flipToggle ? 180 : 0))
    
    .onTapGesture {
      flipCard()
    }
    
  }
}
