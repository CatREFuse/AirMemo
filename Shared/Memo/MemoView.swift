//
//  FlashCardView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI


// UI 测试数据

struct MemoView: View {
  
  @Environment(\.presentationMode) var presentationMode
  
  @State var cards: [FlashCard] = {
    var buffer: [FlashCard] = []
    for i in 0..<3 {
      buffer.append(FlashCard(frontContent: "正面\(i) 😄", backContent: "反面\(i) 😅", index: i, cardState: .waiting))
    }
    return buffer
  }()
  
  @State var dragTranstion = (x: 0 as CGFloat, y: 0 as CGFloat)
  @State var isFinished = false
  
  @State var showActionSheet = false
  
  @State var respiratoryState: RespiratoryState = .fit
  
  
  var body: some View {
    
    
    ZStack {
      
      
      
      // 背景颜色
      Color("BgBase").ignoresSafeArea()
      
      // 呼吸指示区域
//      RespiratoryView(respiratoryState: $respiratoryState)
      RespiratoryDemoView(respiratoryState: $respiratoryState)
        .offset(y: isFinished ? UIScreen.main.bounds.height / 2 : 0)
        .opacity(isFinished ? 0 : 1)
      
      
      
      // 卡片堆叠区域
      VStack {
        HStack {
          Button("退出") {
            presentationMode.wrappedValue.dismiss()
          }
          
          Spacer()
          Button(action: { self.showActionSheet = true }, label: {
            Text("菜单")
            
          })
          .confirmationDialog("请选择功能", isPresented: $showActionSheet, titleVisibility: .visible , actions: {
            Button("正常", action: { self.respiratoryState = .fit })
            Button("稍快", action: { self.respiratoryState = .faster })
            Button("过速", action: { self.respiratoryState = .excess })
          })
        }.padding(.horizontal, 24)
        //        Spacer()
        
        ZStack {
          
          FinishView()
            .opacity(isFinished ? 1 : 0)
            .offset(y: isFinished ? 0 : 200)
            .scaleEffect(isFinished ? 1 : 0.5)
              
          
          CardStackView(
            onSelect: { _transtion in
              self.dragTranstion = _transtion
            },
            onFinish: {
              withAnimation(.easeInOut(duration: 0.4)){
                self.isFinished = true
                
              }
            }
          )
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

