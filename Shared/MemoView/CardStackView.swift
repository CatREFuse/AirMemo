//
//  CardStackView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/16.
//
//  卡片堆叠视图

import SwiftUI


struct CardStackView: View {
  
  @State var cards: [Card]
  
  @Binding var task: TaskModel
  
  @Binding var currentIndex: Int
  
  @Binding var respiratoryState: RespiratoryState
  
  
  @State var isSelecting = false  // 是否进入卡片划走的阈值
  @State var isSwitching = false  // 卡片动画动画触发
  @State var isFlipped = false  // 当前卡片的状态
  @Binding var isFinished: Bool  // 是否翻完
  
  @State var cardsToReview: [UUID] = []
  
  var currentCard: Card {
    cards[currentIndex < cards.count ? currentIndex : cards.count - 1]
  }
  
  var remeberHook: ((_ days: Int) -> Void)?
  var forgetHook: (() -> Void)?
  
  
  
  // 处理下一张
  func handleNext(){
    withAnimation(.spring(response: self.isSwitching ? 0.75 : 0.25, dampingFraction: 0.6, blendDuration: 0.25)) {
      currentIndex += 1
      if self.currentIndex == self.$cards.count {
        self.isFinished = true
      }
    }
  }
  
  // 处理后退
  func handleBack(){
    Vibration.light.vibrate()
    self.isSwitching = true
    if self.currentIndex >= 1
    {
      withAnimation(.spring(response: 0.2, dampingFraction: 1, blendDuration: 1)) {
        self.currentIndex -= 1
      }
      self.cards[currentIndex].cardState = .waiting
    }
  }
  
  // 处理忘记的情况
  func onForget() {
    if let currentCardID = currentCard.cardInHouse?.id {
      let newCardClass = Card(cardID: currentCardID, index: cards.count)
      cards.append(newCardClass)
      task.cardsID.append(currentCardID)
      currentCard.cardInHouse?.count = 0
    }
    forgetHook?()
  }
  
  // 处理记住的情况
  func onRemeber() {
    currentCard.cardInHouse?.count += 1
    currentCard.cardInHouse?.update = Date()
    if let count = currentCard.cardInHouse?.count {
      remeberHook?(TaskFactory.intervalDict[Int(count)])
    }
  }
  
  // 保存任务进度
  func saveTaskProgress() {
    task.currentIndex = currentIndex
    TaskFactory.updateSingleTask(task)
    try? currentCard.viewContext.save()
    
  }
  
  
  enum Indicator {
    case hidden
    case remeber
    case forget
  }
  
  // 手势相关
  @GestureState var dragTransition: CGSize = .zero
  @State var indicator: Indicator = .hidden
  let sensitivity: CGFloat = 50
  var percent: CGFloat {
    get {
      dragTransition.width / sensitivity
    }
  }
  var drag: some Gesture {
    
    DragGesture(minimumDistance: 20)
      .updating($dragTransition) {
        value, state, transaction in
        
        guard respiratoryState != .excess else { return }
        
        state = value.translation
        
        if abs(state.width) >= self.sensitivity && !self.isSelecting { Vibration.light.vibrate()
          
        }
        
        
      }
    
      .onEnded { value in
        
        withAnimation(.spring(response: 0.2, dampingFraction: 0.5, blendDuration: 0.2)) {
          indicator = .hidden
          
        }
        
        if (value.translation.width > self.sensitivity) {
          self.isSwitching = true
          self.currentCard.cardState = .suspend
          onForget()
          handleNext()
          self.isFlipped = false
          
        }
        
        if (value.translation.width < -self.sensitivity) {
          self.isSwitching = true
          self.currentCard.cardState = .solved
          onRemeber()
          handleNext()
          self.isFlipped = false
          
        }
        
        saveTaskProgress()
        
        self.isSelecting = false
        
      }
    
  }
  
  // 主 UI
  var body: some View {
    ZStack {
      
      // 卡组
      VStack {
        
        ZStack {
          ForEach(cards.reversed(), id: \.id){
            card in
            if card.index >= currentIndex - 1 && card.index <= currentIndex + 2
            {
              // -1：已经被划走的卡片，处于屏幕外
              // +0：当前展示卡片
              // +1：下一张卡片，旋转 4 度叠放在底部
              // +2：下两张卡片，旋转 8 度叠放在底部，不透明度为 0
              
              CardInHouseView(cardInHouse: card.cardInHouse)
                .overlay {
                  if respiratoryState == .excess {
                    RoundedRectangle(cornerRadius: 24).padding(24)
                    .foregroundColor(.white.opacity(0.9))
                    .transition(.opacity)
                  }
                }
              
                .disabled(card.index == currentIndex + 1 || respiratoryState == .excess)
                .rotationEffect( {
                  if (card.index <= self.currentIndex - 1) { return .degrees(-12) }
                  if (card.index == self.currentIndex) { return .degrees(self.dragTransition.width / 15)}
                  if (card.index == self.currentIndex + 1) { return .degrees(4)}
                  if (card.index >= self.currentIndex + 2) { return .degrees(8) }
                  return .degrees(0)
                }() )
              
                .offset(x: {
                  if (card.index == self.currentIndex - 1) { return self.cards[card.index].cardState == .solved ? -1.2 * UIScreen.main.bounds.width : 1.2 * UIScreen.main.bounds.width  }
                  if (card.index == self.currentIndex) { return self.dragTransition.width }
                  if (card.index == self.currentIndex + 1) { return 0 }
                  if (card.index == self.currentIndex + 2) { return 0 }
                  return 0
                }() , y: 0)
              
                .opacity(card.index == self.currentIndex + 2 ? 0 : 1)
                .animation(.spring(response: self.isSwitching ? 0.75 : 0.2, dampingFraction: 0.6, blendDuration: 0.25), value: self.dragTransition.width)
                .gesture(drag)
              
                .onChange(of: self.dragTransition) {
                  value in
                  self.isSwitching = (value.width == 0)
                  self.isSelecting = abs(value.width) <= self.sensitivity ? false : true
                }
              
              
            }
          }
        }
        Spacer()
      }
      .onAppear {
        self.currentIndex = self.task.currentIndex
        
        
      }
      
      // 指示器
      VStack {
        Spacer()
        HStack() {
          HStack {
            Spacer()
            Text("记得")
              .foregroundColor(.white)
              .font(.headline)
          }
          .padding(12)
          .frame(width: 120, height: 120, alignment: .center)
          .background(.green)
          .cornerRadius(.infinity)
          .offset(x: self.indicator == .remeber ? -70 : -120)
          .opacity(self.indicator == .remeber ? 1 : 0)
          
          Spacer()
          
          HStack {
            Text("忘记")
              .foregroundColor(.white)
              .font(.headline)
            Spacer()
          }
          .padding(12)
          .frame(width: 120, height: 120, alignment: .center)
          .background(.red)
          .cornerRadius(.infinity)
          .offset(x: self.indicator == .forget ? 70 : 120)
          .opacity(self.indicator == .forget ? 1 : 0)
        }
        Spacer()
      }
      .onChange(of: dragTransition.width) {
        width in
        withAnimation(.spring(response: 0.2, dampingFraction: 0.5, blendDuration: 0.2)) {
          if width >= self.sensitivity {
            indicator = .forget
            
          } else if width <= -self.sensitivity {
            indicator = .remeber
            
          } else {
            indicator = .hidden
          }
        }
      }
    }
  }
}


// 预览
struct CardStackView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
      .environment(\.managedObjectContext,
                    CloudData.shared.container.viewContext)
  }
}


//func cardsGenerator() -> [FlashCard] {
//  var buffer: [FlashCard] = []
//  for i in 0..<9 {
//    buffer.append(FlashCard(frontContent:
//"""
//# mountain - \(i)
//
/// ˈmaʊntən /
//
//## 提示
//
//They continued along the flank of the mountain.
//They continued along the flank of the mountain.
//
//
//![](https://images.unsplash.com/25/peak.jpg?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8bW91dGFpbnxlbnwwfHwwfHw%3D&auto=format&fit=crop&w=900&q=60)
//""",
//                            backContent:
//"""
//# mountain - \(i)
//
/// ˈmaʊntən /
//
//## 汉语释义
//
//n.山，高山；许多，大量（a mountain/mountains of）；（食物的）过剩，积压
//【名】 （Mountain）（英）芒廷（人名）
//""",
//                            index: i, cardState: .waiting))
//  }
//  return buffer
//}
