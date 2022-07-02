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
      if cardFlipped {
        Markdown(card.backContent)
          .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
          .markdownStyle(style)
      } else {
        Markdown(card.frontContent)
          .markdownStyle(style)
      }
 
      Spacer()
    }
    .padding(24)
    .frame(maxWidth: .infinity)
    .frame(height: 512)
    .background(Color("BgCard").drawingGroup())
    .cornerRadius(24)
    
//    .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color("BgOverlay"), lineWidth: 1.5))
//    .overlay(
//      RoundedRectangle(cornerRadius: 24).stroke(Color("TextDisable"), lineWidth: 1)
//        .scaleEffect(0.99)
//        .drawingGroup()
//      )
    
    .padding(24)
    .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.04), radius: 7.19, y: 1.88)
    
    .modifier(FlipEffect(flipped: $cardFlipped, angle: flipToggle ? 180 : 0))
    
    .onTapGesture {
      flipCard()
    }
    
  }
}


struct CardView_Previews: PreviewProvider {
    static var previews: some View {
      CardView(card: FlashCard(frontContent: "正面", backContent: "反面", index: 1, cardState: .suspend))
      CardStackView()
    }
}
