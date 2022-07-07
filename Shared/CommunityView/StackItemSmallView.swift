//
//  StackItemSmallView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/1.
//

import SwiftUI

struct StackItemSmallView: View {
  
  var stack: FlashCardStack
  
  var body: some View {
    HStack(alignment: .center, spacing: 12) {
      FlashCardStackMiniView(flashCardStack: stack)
        .scaleEffect(100 / 1000)
        .frame(width: 50, height: 62)
        .cardShadow()
      
      VStack(alignment: .leading, spacing: 4) {
        Text(stack.title)
          .textStyle(TextStyle.辅助标题)
          .foregroundColor(Color("TextMain"))
        
        Text("\(stack.author) 发布")
          .textStyle(TextStyle.辅助)
        
        
        Text("\(stack.amount) 张卡片")
          .textStyle(TextStyle.辅助)
        
      }
      .foregroundColor(Color("TextTertiary"))
      
      Spacer()
      
      VStack(alignment: .center, spacing: 4) {
        Button("购买", action: {})
          .frame(width: 48)
          .buttonStyle(size: .small)
        
        CreditView(price: stack.price)
      }
    }
  }
}

var stacks = CommunityFlashCardStacksModel()

struct StackItemSmallView_Previews: PreviewProvider {
  
  static var previews: some View {
    StackItemSmallView(stack: stacks.suitableStacks[0])
  }
}
