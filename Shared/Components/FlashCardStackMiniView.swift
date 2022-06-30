//
//  CardStackMiniView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/30.
//

import SwiftUI
import NetworkImage


struct FlashCardStackMiniView: View {
  var flashCardStack: FlashCardStack
  var body: some View {
    ZStack {
      VStack {}
      .frame(width: 300, height: 500, alignment: .center)
      .foregroundColor(Color("TextTertiary"))
      .padding(24)
      .background(Color("BgCard"))
      .cornerRadius(24)
      .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("TextDisable"), lineWidth: 1))
      .cardShadow()
        .rotationEffect(.degrees(6))
      
      FlashCardCover(flashCardStack: flashCardStack)
    }
  }
}



struct FlashCardCover: View {
  
  var flashCardStack: FlashCardStack
  
  var body: some View {
      
      VStack(spacing: 16) {
        HStack {
          Text("封面")
          Spacer()
          Text("\(flashCardStack.amount) 张卡片")
        }
        .font(.subheadline)
        
        HStack {
          Text(flashCardStack.title)
            .font(.system(size: 20, weight: .semibold))
            .foregroundColor(Color("TextMain"))
          Spacer()
        }
        
        NetworkImage(url: URL(string: flashCardStack.coverURL)) { image in
          image.resizable().scaledToFill().cornerRadius(8).padding(12)
        }
        
        HStack {
          VStack(alignment: .leading, spacing: 8) {
            Text("@\(flashCardStack.author) 发布")
            Text("\(flashCardStack.updateTimeFormatted)")
          }
          .font(.subheadline)
          Spacer()
        }
        
        
      }
      .frame(width: 300, height: 500, alignment: .center)
      .foregroundColor(Color("TextTertiary"))
      .padding(24)
      .background(Color("BgCard"))
      .cornerRadius(24)
      .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("TextDisable"), lineWidth: 1))
      .cardShadow()
    }
  
}



struct FlashCardStackMiniView_Previews: PreviewProvider {
  
  static var previews: some View {
    FlashCardStackMiniView(
      flashCardStack:
        FlashCardStack(
          title: "考研英语大纲词汇卡组",
          author: "AirMemo 运营小组",
          amount: 7224,
          price: .free,
          updateTime: Date(timeIntervalSinceNow: TimeInterval(-120)),
          coverURL: "https://oss.catrefuse.com/img/00HV9t",
          description: "对照最新考试大纲更新，附有英美发音和助记图片，列出阅读经典例句。")
    )
  }
  
}
