//
//  TaskItem.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/2.
//

import Foundation

class TaskItem {
  
  var uuid = UUID()
  var flashCardStack: FlashCardStack
  var isFinished: Bool
  var progress: (done: Int, sum: Int)
  
  init(flashCardStack: FlashCardStack, isFinished: Bool, progress: (done: Int, sum: Int)) {
    self.flashCardStack = flashCardStack
    self.isFinished = isFinished
    self.progress = progress
  }
}

class TaskItemsModel: ObservableObject {
  @Published var taskItems: [TaskItem]
  
  init() {
    self.taskItems = [
      TaskItem(flashCardStack: 产品设计与开发, isFinished: false, progress: (done: 0, sum: 25)),
      TaskItem(flashCardStack: 考研英语大纲词汇卡组, isFinished: false, progress: (done: 0, sum: 50)),
      TaskItem(flashCardStack: 大学俄语四级题库, isFinished: true, progress: (done: 25, sum: 25)),
      TaskItem(flashCardStack: 新概念英语, isFinished: true, progress: (done: 0, sum: 25))
    ]
  }
}
