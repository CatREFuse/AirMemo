//
//  TaskView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/21.
//

import SwiftUI
import CoreData

struct TaskView: View {
  
  @Environment(\.managedObjectContext) var viewContext: NSManagedObjectContext
  
  @FetchRequest(sortDescriptors: []) var stacks: FetchedResults<StackInHouse>
  @FetchRequest(sortDescriptors: []) var cards: FetchedResults<CardInHouse>
  
  
  @StateObject var taskFactory = TaskFactory()
  
  func refreshTask() {
    taskFactory.tasks = TaskFactory.generateTask(stacks: stacks, cards: cards)
  }
  
  var body: some View {
    VStack {
      Button(action: {
        refreshTask()
        print(taskFactory.tasks)
      }) {
        Text("刷新任务")
      }
      ForEach(taskFactory.tasks, id: \.stackID) { task in
        let stack = getStackById(id: task.stackID)
        TaskItemView(title: stack?.title ?? "N/A", progress: task.currentIndex, max: task.cardsID.count)
      }
    }
    .onAppear {
//      if taskFactory.updateFlag {
        refreshTask()
//      }
      
      
    }
  }
  
  func getStackById(id: UUID) -> StackInHouse? {
    for stack in stacks {
      if stack.id == id {
        return stack
      }
    }
    return nil
  }
}

struct TaskView_Previews: PreviewProvider {
  static var previews: some View {
    TaskView()
  }
}
