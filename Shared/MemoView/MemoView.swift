//
//  FlashCardView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI
import CoreData

struct TimingMessage {
  var message: String = "message"
  var color: Color = .green
  var duration: CGFloat = 2
}

struct MemoView: View {
  
  @Binding var task: TaskModel
  @State var currentIndex = 0
  
  
  var onDismiss: (() -> Void)?
  
  //  @State var cards: [FlashCard] = []
  @State var dragTranstion = (x: 0 as CGFloat, y: 0 as CGFloat)
  @State var isFinished = false
  @State var showActionSheet = false
  @State var respiratoryState: RespiratoryState = .fit
  @State var current = 0
  @State var max = 10
  
  @State var timingMessage = TimingMessage(message: "") {
    didSet {
      withAnimation(.easeOut) {
        self.messageOpacity = 1
        
      }
      withAnimation(.easeOut.delay(timingMessage.duration)) {
        self.messageOpacity = 0
      }
    }
  }
  
  @State var messageOpacity: CGFloat = 0
  
  var cards: [Card] {
    
    var buffer: [Card] = []
    for (index, cardID) in task.cardsID.enumerated() {
      buffer.append(Card(cardID: cardID, index: index))
    }
    return buffer
  }
  
  var body: some View {
    
    ZStack {
      
      let cardStackView = CardStackView(
        cards: cards,
        task: $task,
        currentIndex: $currentIndex,
        isFinished: $isFinished,
        remeberHook: { days in
          withAnimation(.easeInOut) {
            timingMessage.message = "+ \(days)天"
            timingMessage.color = .green
          }
          
        },
        forgetHook: {
          withAnimation(.easeInOut){
            timingMessage.message = "重新加入任务队列"
            timingMessage.color = .red
          }
        }
      )
      
      // 背景颜色
      //      Color("BgBase").ignoresSafeArea()
      
      WaveSeaView(state: $respiratoryState)
        .onTapGesture {
          withAnimation(.easeInOut(duration: 2)) {
            respiratoryState = .faster
          }
        }
      
      // 呼吸指示区域
      RespiratoryDemoView(respiratoryState: $respiratoryState)
        .offset(y: isFinished ? UIScreen.main.bounds.height / 2 : 0)
        .opacity(isFinished ? 0 : 1)
      
      // 卡片堆叠区域
      VStack {
        
        // 退出    菜单
        
        ZStack{
          HStack() {
            
            if !isFinished {
              Button(action: {
                showActionSheet = true
              }) {
                Icon("bx-menu-alt-left", size: .large)
              }
              .confirmationDialog("操作", isPresented: $showActionSheet, actions: {
                Button("退出记忆任务") {
                  onDismiss?()
                }
                .foregroundColor(.red)
              })
            } else {
              Button(action: { onDismiss?() } ) {
                Text("关闭")
              }
            }
            
            
            Spacer()
            
            
            if !isFinished {
              
              VStack(alignment: .trailing, spacing: 0) {
                Text("\(currentIndex + 1)")
                  .font(.custom("Montserrat-Bold", size: 30))
                  .foregroundColor(Color("TextMain"))
                  .lineSpacing(30)
                  .frame(height: 30)
                Text("/ \(task.cardsID.count)")
                  .font(.custom("Montserrat-Regular", size: 16))
                  .lineSpacing(16)
                  .foregroundColor(Color("TextDisable"))
              }
              .multilineTextAlignment(.trailing)
              
            }
            
          }
          HStack(alignment: .center) {
            Text(timingMessage.message)
              .foregroundColor(timingMessage.color)
              .opacity(messageOpacity)
              .font(.custom("Montserrat-Medium", size: 17))
          }
        }
        //        .frame(minHeight: 52)
        .padding(.horizontal, 24)
        
        
        ZStack {
          
          FinishView(onDismiss: onDismiss)
            .opacity(isFinished ? 1 : 0)
            .offset(y: isFinished ? 0 : 200)
            .scaleEffect(isFinished ? 1 : 0.5)
          
          cardStackView
          
        }
      }
      
      
      
      
      
      // 滑动手势指示
      Group{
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
      
    }
    .navigationBarBackButtonHidden(true)
    .onAppear {
      print(task.stackID)
    }
  }
  
}


struct FlashCardView_Previews: PreviewProvider {
  static var previews: some View {
    Group {
      ContentView()
    }
  }
}

