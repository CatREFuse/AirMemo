//
//  StackItemLargeView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/30.
//

import SwiftUI

struct StackItemLargeView: View {
  
  var flashCardStack: FlashCardStack
  
  var body: some View {
    HStack(spacing: 8) {
      VStack(spacing: 4) {
        FlashCardStackMiniView(flashCardStack: flashCardStack)
          .scaleEffect(100 / 500)
          .scaledToFit()
      }
      .frame(width: 100, height: 100, alignment: .center)
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 10, y: 4)
      
      VStack(alignment: .leading, spacing: 6) {
        Text(flashCardStack.title)
          .font(.system(size: 20, weight: .medium, design: .default))
          .lineLimit(1)
        Text("\(flashCardStack.author) 发布")
          
          .foregroundColor(Color("TextTertiary"))
        Text(flashCardStack.description)
          .foregroundColor(.secondary)
          
          .lineLimit(2)
        
        HStack {
          Button("购买", action: {})
            .frame(width: 52)
            .buttonStyle(size: .regular)
            
          Spacer()
          
          Text("\(flashCardStack.amount) 张" )

          Spacer()
          
          HStack(spacing: 4) {
            Image("coin-line")
              .renderingMode(.template)
              .resizable()
              .frame(width: 16, height: 16, alignment: .center)
            Text(flashCardStack.price == .free ? "免费" : "\(flashCardStack.price.getCredit())")
            
          }
          
        }
        
        .foregroundColor(.secondary)
      }
      .font(.system(size: 12))
      .foregroundColor(Color("TextMain"))
    }
  }
}

struct StackItemLargeView_Previews: PreviewProvider {
  static var previews: some View {
    StackItemLargeView(flashCardStack: 考研英语大纲词汇卡组)
                        
  }
}
