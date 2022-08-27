//
//  CardView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI
import MarkdownUI
import CoreData





struct CardView<FrontContent: View, BackContent: View>: View {
  
  func flipCard() {
    
    withAnimation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.25)) {
      self.flipToggle.toggle()
    }
    
  }
  
  @State var cardFlipped = true
  @State var flipToggle = false
  
  var frontView: () -> FrontContent
  var backView: () -> BackContent
  
  var body: some View {
    VStack {
      
      HStack {
        Text(cardFlipped ? "背面" : "正面")
          .textColor("TextTertiary")
        Spacer()
//        Icon("volume-down-line", size: .large)
//          .foregroundColor(Color("TextTertiary"))
      }
      .rotation3DEffect(.degrees(cardFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
      
      if cardFlipped {
        backView()
          .rotation3DEffect(.degrees(cardFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
      } else {
        frontView()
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
        CardInHouseView()
      }
    }
}

struct CardPreView: View {
  
  let style = MarkdownStyle(font: .custom("Montserrat", size: 16), foregroundColor: Color("TextMain"), measurements: .init(codeFontScale: 0.8))
  
  var frontContent: String
  var backContent: String
  
  var body: some View {
    CardView(frontView: {
      Markdown(frontContent)
        .markdownStyle(style)
    }, backView: {
      Markdown(backContent)
        .markdownStyle(style)
    })
    .multilineTextAlignment(.leading)
  }
}

struct CardInHouseView: View {
  var cardInHouse: CardInHouse?
  
  var body: some View {
    CardPreView(frontContent: cardInHouse?.frontContent ?? "N/A" , backContent: cardInHouse?.backContent ?? "N/A")
  
  }
}


enum CardState {
  case suspend
  case solved
  case waiting
}

class Card: Identifiable {
  var index: Int
  var cardInHouse: CardInHouse?
  
  var cardState = CardState.suspend
  
  var frontContent: String { cardInHouse?.frontContent ?? "N/A" }
  var backContent: String { cardInHouse?.backContent ?? "N/A" }
  
  let viewContext = CloudData.shared.container.viewContext
  
  init(cardID: UUID, index: Int) {
    let cardRequest = NSFetchRequest<CardInHouse>(entityName: "CardInHouse")
    cardRequest.predicate = NSPredicate(format: "id == %@", cardID as CVarArg)
    let card = try? viewContext.fetch(cardRequest).first
    self.index = index
    self.cardInHouse = card
  }
  
}
