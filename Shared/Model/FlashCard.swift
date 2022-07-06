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

//
//  FalshCardContent.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/2.
//

import Foundation
import SwiftUI



class Card {
  var stackID: String
  var cardID: String
  
  init(stackID: String, cardID: String) {
    self.stackID = stackID
    self.cardID = cardID
  }
}

class VocabularyCard: Card {
  var vocabulary: String
  var soundmark: String?
  var soundUrl: String?
  var imgUrl: String?
  var frontTips: [(title: String, content: String)]
  var backParaphrase: [(title: String, content: String)]
  
  init(stackID: String,
       cardID: String,
       vocabulary: String,
       soundmark: String?,
       soundUrl: String?,
       imgUrl: String?,
       frontTips: [(title: String, content: String)],
       backParaphrase: [(title: String, content: String)]) {
    self.vocabulary = vocabulary
    self.soundmark = soundmark
    self.soundUrl = soundUrl
    self.imgUrl = imgUrl
    self.frontTips = frontTips
    self.backParaphrase = backParaphrase
    
    super.init(stackID: stackID, cardID: cardID)
  }
  
  convenience init(_ index: Int) {
    self.init(stackID: "1",
              cardID: String(index),
              vocabulary: "",
              soundmark: "mountain - \(index)",
              soundUrl: nil,
              imgUrl: "https://oss.catrefuse.com/img/0hFeVI",
              frontTips: [(title: "提示", content: "They continued along the flank of the mountain.")],
              backParaphrase: [(title: "释义",
                                content: "n.山，高山；许多，大量（a mountain/mountains of）；（食物的）过剩，积压【名】 （Mountain）（英）芒廷（人名）"),
                               (title: "例句",
                                content: "They continued along the flank of the mountain.")])
  }
}

class MarkdownCard: Card {
  
  var frontConent: String
  var backContent: String
  
  init(stackID: String, cardID: String, frontContent: String, backContent: String) {
    
    self.frontConent = frontContent
    self.backContent = backContent
    
    super.init(stackID: stackID, cardID: cardID)
    
  }
  
  convenience init(_ index: Int) {
    self.init(
      stackID: "1",
      cardID: String(index),
      frontContent: """
# A/B 测试
A/B Testing
第 \(index) 张

### 提示
属于比较方法的一种。
""",
      backContent: """
# mountain - \(index)

/ ˈmaʊntən /

# A/B 测试
A/B Testing
第 \(index) 张

### 定义

使用 A/B 测试比较同一设计不同版本之间的差异，找到与既定对象相较在统计学方面更优秀的作品。

A/B 测试是一种最优化技术，可以让你更清楚地看出同一设计不同版本之间的差异，从而找到与业务目标更相符的对象。随机指派不同的人进行以下测试「A」测试和「B」测试，达到统计学相关样品的尺寸。测试后你可以决定哪一份设计更接近你的目标。
""")
  }
}


class FlashCardStackModel: ObservableObject {
  
  @Published var cards: [Card]
  
  init() {
    self.cards = []
    for i in 0..<25 {
      self.cards.append(VocabularyCard.init(i))
    }
  }
}
