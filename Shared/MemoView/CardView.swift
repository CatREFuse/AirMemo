//
//  CardView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI
import MarkdownUI

let style = MarkdownStyle(font: .custom("Montserrat", size: 16), foregroundColor: Color("TextMain"), measurements: .init(codeFontScale: 0.8))

struct CardView: View {
  
  func flipCard() {
    
    withAnimation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.25)) {
      self.flipToggle.toggle()
    }
    
  }
  
  
  var card: FlashCard

  
  @State var cardFlipped = true
  @State var flipToggle = false
  

  
  var body: some View {
    VStack {
      
      HStack {
        Text(cardFlipped ? "背面" : "正面")
          .textColor("TextTertiary")
        Spacer()
        Icon("volume-down-line", size: .large)
          .foregroundColor(Color("TextTertiary"))
      }
      .rotation3DEffect(.degrees(cardFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
      
      if cardFlipped {
        ScrollView {
          VStack {
            Markdown(card.backContent)
              .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
            .markdownStyle(style)
            Spacer()
          }
        }
      } else {
        ScrollView {
          VStack {
            Markdown(card.frontContent)
              .markdownStyle(style)
            Spacer()
          }
        }
      }
 
      Spacer()
    }
    .padding(24)
    .frame(maxWidth: .infinity)
    .frame(height: 512)
    
    .background(
      Color("BgCard")
        .cornerRadius(24)
        
        .drawingGroup()
        
    )
    .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 8, y: 4)
    
    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("Divider"), lineWidth: 0.5))
    .padding(24)
    
    .modifier(FlipEffect(flipped: $cardFlipped, angle: flipToggle ? 180 : 0))
    
    .onTapGesture {
      Vibration.light.vibrate()
      flipCard()
    }
    
  }
}


struct CardView_Previews: PreviewProvider {
    static var previews: some View {
      ZStack {
        Color("BgBase").ignoresSafeArea()
        CardView(card: FlashCard(frontContent: "# 正面", backContent: "# 反面", index: 1, cardState: .suspend))
      }
      CardStackView(cards: cardsGenerator(), isFinished: .constant(false))
    }
}
