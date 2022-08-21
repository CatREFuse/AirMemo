//
//  MemoTaskModel.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/21.
//

import Foundation
import CoreData
import SwiftUI

struct TaskModel: Encodable, Decodable {
  var date = Date()
  var currentIndex = 0
  var stackID: UUID
  var cardsID: [UUID]
}

class TaskFactory: ObservableObject{
  
  @Published var tasks: [TaskModel]
  
  init() {
    tasks = TaskFactory.load() ?? []
  }
  
  static let key = "TodayTask"
  static let taskUpdateKey = "TodayTaskUpdate"
  
  var updateFlag: Bool {
    get {
      // 如果当前日期和最后一次更新日期不一样，则更新标志为 true
      return Date().getDateString(format: "YYYY-MM-dd") != UserDefaults.standard.string(forKey: TaskFactory.taskUpdateKey) ?? ""
    }
  }
  
  var reviewCount = 20
  var incomingCount = 10
  
  func save(_ taskJson: [TaskModel]) {
    // 保存 json 到 User Default
    if let taskJsonEncoded = try? JSONEncoder().encode(taskJson) {
      UserDefaults.standard.set(taskJsonEncoded, forKey: TaskFactory.key)
    }
  }
  
  static func load() -> [TaskModel]? {
    // 从 User Default 载入 json
    if let data = UserDefaults.standard.data(forKey: TaskFactory.key) {
      if let taskJson = try? JSONDecoder().decode([TaskModel].self, from: data) {
        return taskJson
      }
      return nil
    }
    return nil
  }
  
  static func generateTask(date: Date = Date(),
                           stacks: FetchedResults<StackInHouse>,
                           cards: FetchedResults<CardInHouse>) -> [TaskModel] {
    
    let intervalDict = [0, 2, 4, 7, 15, 30, 60]
    var buffer: [TaskModel] = []
    
    for stack in stacks {
      var stackJsonItemBuffer = TaskModel(currentIndex: 0, stackID: stack.id!, cardsID: [])
      for card in cards.shuffled() {
        if card.stack == stack {
          let daysInterval = Date.dateDiff(start: card.update ?? date, end: date)
          let countDay = intervalDict[daysInterval]
          if daysInterval >= countDay {
            stackJsonItemBuffer.cardsID.append(card.id!)
          }
        }
      }
      buffer.append(stackJsonItemBuffer)
    }
    
    // 标定更新时间
    UserDefaults.standard.set(Date().getDateString(format: "YYYY-MM-dd"), forKey: TaskFactory.taskUpdateKey)
    
    return buffer
  }
}
