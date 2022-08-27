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
  
  static let intervalDict = [0, 2, 4, 7, 15, 30, 60]
  
  @Published var tasks: [TaskModel]
  
  var viewContext = CloudData.shared.container.viewContext
  
  init() {
    tasks = TaskFactory.load() ?? []
  }
  
  static let key = "TodayTask"
  static let taskUpdateKey = "TodayTaskUpdate"
  
  var updateFlag: Bool {
    // 如果当前日期和最后一次更新日期不一样，则更新标志为 true
    Date().getDateString(format: "YYYY-MM-dd") != UserDefaults.standard.string(forKey: TaskFactory.taskUpdateKey) ?? ""
  }
  
  var reviewCount = 20
  var incomingCount = 10
  
  static func save(_ tasks: [TaskModel]) {
    // 保存 json 到 User Default
    if let taskJsonEncoded = try? JSONEncoder().encode(tasks) {
      UserDefaults.standard.set(taskJsonEncoded, forKey: TaskFactory.key)
    }
  }
  
  static func updateSingleTask(_ task: TaskModel) {
    if let data = UserDefaults.standard.data(forKey: TaskFactory.key) {
      if var tasks = try? JSONDecoder().decode([TaskModel].self, from: data) {
        for (index, item) in tasks.enumerated() {
          if task.stackID == item.stackID {
            tasks.remove(at: index)
            tasks.insert(task, at: index)
            TaskFactory.save(tasks)
            print("Task saved!")
            return
          }
        }
      }
    }
    print("Task not saved!")
  }
  
  static func load() -> [TaskModel]? {
    // 从 User Default 载入 json
    if let data = UserDefaults.standard.data(forKey: TaskFactory.key) {
      if let taskJson = try? JSONDecoder().decode([TaskModel].self, from: data) {
        print("tasks loaded")
        return taskJson
      }
      print("tasks load failed")
      return nil
    }
    print("tasks load failed")
    return nil
  }
  
  func load() {
    if let tasks = TaskFactory.load()
    {
      self.tasks = tasks
    }
  }
  
  static func remove(stackId: UUID) {
    // 清除任务
    if let data = UserDefaults.standard.data(forKey: TaskFactory.key) {
      if var taskJson = try? JSONDecoder().decode([TaskModel].self, from: data) {
        for (index, item) in taskJson.enumerated() {
          if item.stackID == stackId {
            taskJson.remove(at: index)
            TaskFactory.save(taskJson)
            print("removed")
          }
        }
      }
    }
  }
  
  func generateTask(date: Date = Date()) {
    
    let stackRequest = NSFetchRequest<StackInHouse>(entityName: "StackInHouse")
    let cardRequest = NSFetchRequest<CardInHouse>(entityName: "CardInHouse")
    
    let stacks = try? viewContext.fetch(stackRequest)
    let cards = try? viewContext.fetch(cardRequest)
    
    
    var buffer: [TaskModel] = []
    
    for stack in stacks ?? [] {
      var stackJsonItemBuffer = TaskModel(currentIndex: 0, stackID: stack.id!, cardsID: [])
      for card in cards?.shuffled() ?? [] {
        if card.stack == stack {
          let daysInterval = Date.dateDiff(start: card.update ?? date, end: date)
          let countDay = TaskFactory.intervalDict[daysInterval]
          if daysInterval >= countDay {
            stackJsonItemBuffer.cardsID.append(card.id!)
          }
        }
      }
      buffer.append(stackJsonItemBuffer)
    }
    
    // 标定更新时间
    UserDefaults.standard.set(Date().getDateString(format: "YYYY-MM-dd"), forKey: TaskFactory.taskUpdateKey)
    
    tasks = buffer
    TaskFactory.save(tasks)
  }
}
