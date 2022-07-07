//
//  TaskItemView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct TaskItemView: View {
  var taskItem: TaskItem
  
  var body: some View {
    HStack(spacing: 8) {
      
      FlashCardStackMiniView(flashCardStack: taskItem.flashCardStack)
        .scaleEffect(100 / 750)
        .frame(width: 64, height: 80, alignment: .center)
//        .cardShadow()
        
      
      VStack(alignment: .leading, spacing: 4) {
        
        Text(taskItem.flashCardStack.title)
          .font(.system(size: 18, weight: .medium))
          .foregroundColor(Color("TextMain"))
        
        HStack(alignment: .firstTextBaseline, spacing: 0) {
          Text(String(taskItem.progress.done))
            .font(.custom("Din Alternate", size: 20))
          Text("/" + String(taskItem.progress.sum))
            .font(.custom("Din Alternate", size: 14))
            .foregroundColor(Color("TextTertiary"))
          
        }
        .foregroundColor(Color("TextMain"))
      }
      .opacity(taskItem.isFinished ? 0.2 : 1)
      Spacer()
      
      Image(taskItem.isFinished ? "bxs-check-circle" :  "arrow-right-line")
        .renderingMode(.template)
        .resizable()
        .frame(width: 36, height: 36, alignment: .center)
        .foregroundColor(taskItem.isFinished ? Color.green : Color("TextTertiary"))
    }
  }
}

struct TaskItemView_Previews: PreviewProvider {
  static var previews: some View {
    VStack {
      TaskItemView(taskItem: TaskItem(flashCardStack: 产品设计与开发, isFinished: false, progress: (done: 0, sum: 25)))
      TaskItemView(taskItem: TaskItem(flashCardStack: 世界现代设计史卡组, isFinished: true, progress: (done: 0, sum: 25)))
    }
  }
}
