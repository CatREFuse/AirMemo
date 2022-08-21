//
//  FlashCardStarck.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/30.
//

import Foundation

enum Price: Equatable {
  case free
  case credit(amount: Int)
  
  func getCredit() -> Int {
    switch self {
    case .free:
      return 0
    case .credit(let amount):
      return amount
    }
  }
}

class FlashCardStack {
  let id: String
  let title: String
  let author: String
  var amount: Int
  var price: Price
  var updateTime: Date
  var coverURL: String
  var description: String
  
  init(id: String, title: String, author: String, amount: Int, price: Price, updateTime: Date, coverURL: String, description: String) {
    self.id = id  // 卡组 ID
    self.title = title  // 卡组名称
    self.author = author  // 卡组作者
    self.amount = amount  // 卡组数量
    self.price = price  // 卡组价格
    self.updateTime = updateTime  // 最后一次更新时间
    self.coverURL = coverURL  // 封面图片 URL
    
    self.description = description  // 卡组简介
    
    
  }
  
  var updateTimeFormatted: String {
    get {
      let df = DateFormatter()
      df.dateFormat = "MM.dd HH:mm"
      return df.string(from: self.updateTime)
    }
  }
  
  
}

class CommunityFlashCardStacksModel: ObservableObject {
  @Published var topSearchStacks: [FlashCardStack]
  @Published var suitableStacks: [FlashCardStack]
  @Published var latestStacks: [FlashCardStack]
  
 
  
  init() {
    self.topSearchStacks = [考研英语大纲词汇卡组, 设计心理学概念卡组, 设计方法与策略 ]
  
    self.suitableStacks = [设计方法与策略, 世界现代设计史卡组, 设计方法与策略, 设计心理学概念卡组, 新概念英语]
    
    self.latestStacks = [考研英语大纲词汇卡组, 设计心理学概念卡组, 设计方法与策略 ]
    
  }
}


let 考研英语大纲词汇卡组 = FlashCardStack(
  id: "1",
  title: "考研英语大纲词汇卡组",
  author: "AirMemo 运营小组",
  amount: 7224,
  price: .free,
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-12345)),
  coverURL: "https://oss.catrefuse.com/img/00HV9t",
  description: "对照最新考试大纲更新，附有英美发音和助记图片，列出阅读经典例句。")

let 设计心理学概念卡组 = FlashCardStack(
  id: "2",
  title: "设计心理学概念卡组",
  author: "AirMemo 设计小组",
  amount: 180,
  price: .credit(amount: 1390),
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-64634)),
  coverURL: "https://oss.catrefuse.com/img/7oME29",
  description: "设计心理学全 4 册中较重要内容，适合设计学考研学生。")

let 世界现代设计史卡组 = FlashCardStack(
  id: "3",
  title: "世界现代设计史",
  author: "AirMemo 设计小组",
  amount: 891,
  price: .credit(amount: 50),
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-4123)),
  coverURL: "https://oss.catrefuse.com/img/YlSNKr",
  description: "王受之《世界现代设计史》时间线整理卡组。")

let 新概念英语 = FlashCardStack(
  id: "4",
  title: "新概念英语单词",
  author: "CatREFuse",
  amount: 981,
  price: .credit(amount: 648),
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-36032)),
  coverURL: "https://oss.catrefuse.com/img/Ox75dy",
  description: "新概念英语所有单词。")

let 大学俄语四级题库 = FlashCardStack(
  id: "5",
  title: "大学俄语四级题库",
  author: "俄语小王",
  amount: 8911,
  price: .credit(amount: 100),
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-942)),
  coverURL: "https://oss.catrefuse.com/img/pvJ9cd",
  description: "大学俄语四级考纲词汇。")

let 设计方法与策略 = FlashCardStack(
  id: "6",
  title: "设计方法与策略",
  author: "草莓设计",
  amount: 140,
  price: .free,
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-620)),
  coverURL: "https://oss.catrefuse.com/img/xr2psW",
  description: "设计方法与策略所有条目。")

let 产品设计与开发 = FlashCardStack(
  id: "7",
  title: "产品设计与开发",
  author: "CatREFuse",
  amount: 434,
  price: .credit(amount: 500),
  updateTime: Date(timeIntervalSinceNow: TimeInterval(-3601)),
  coverURL: "https://oss.catrefuse.com/img/Ox75dy",
  description: "产品设计与开发考点内容。")
