//
//  FlashCard.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/28.
//

import Foundation

enum CardState {
  case suspend
  case solved
  case waiting
}

enum CardClass {
  case vocabulary
  case poem
}

class FlashCard: Identifiable{
  
  let frontContent: String
  let backContent: String
  var cardState: CardState
  var index: Int
  
  init(frontContent: String, backContent: String, index: Int, cardState: CardState) {
    self.frontContent = frontContent
    self.backContent = backContent
    self.index = index
    self.cardState = cardState
  }
}
