//
//  TaskView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/21.
//

import SwiftUI
import CoreData
import Alamofire

struct TaskView: View {
  
  @Environment(\.managedObjectContext) var viewContext: NSManagedObjectContext
  
  @FetchRequest(sortDescriptors: []) var stacks: FetchedResults<StackInHouse>
  //  @FetchRequest(sortDescriptors: []) var cards: FetchedResults<CardInHouse>
  
  @StateObject var taskFactory = TaskFactory()
  @State var showMemoView = false
  @State var currentTask: TaskModel = TaskModel(stackID: UUID(), cardsID: [])
  
  func refreshTask() {
    taskFactory.generateTask()
    print("task refreshed")
  }
  
  func reloadTaskJSON() {
    taskFactory.load()
  }
  
  var body: some View {
    VStack {
      
      if (taskFactory.tasks.count == 0) {
        VStack {
          Icon("file-paper-2-line", size: .xxxxlarge)
          Text("暂时没有任务")
            .font(.headline)
        }
        .foregroundColor(Color("TextDisable"))
        .frame(height: 360)
      }
      
      
      
      ForEach(taskFactory.tasks, id: \.stackID) { task in
        let stack = getStackById(id: task.stackID)
        Button(action: {
          if task.currentIndex == task.cardsID.count { return }
          currentTask = task
          showMemoView = true
          
        }) {
          if let stack = stack {
            TaskItemView(title: stack.title!, progress: task.currentIndex, max: task.cardsID.count)
              .fullScreenCover(isPresented: $showMemoView) { MemoView(task: $currentTask, onDismiss: {
                showMemoView = false
                reloadTaskJSON()
              })
              }
          }
        }
        
      }
      
      
    }
    .onAppear {
      
      reloadTaskJSON()
      if taskFactory.updateFlag {
        refreshTask()
        print("by auto")
      }
      
    }
  }
  
  func getStackById(id: UUID) -> StackInHouse? {
    return stacks.filter { $0.id == id }.first ?? nil
  }
}

struct TaskView_Previews: PreviewProvider {
  static var previews: some View {
    TaskView()
      .environment(\.managedObjectContext,
                    CloudData.shared.container.viewContext)
  }
}


