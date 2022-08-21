//
//  TaskItemView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct TaskItemView: View {
  var title = "任务标题"
  var progress = 0
  var max = 25
  var isFinished: Bool {
    progress == max
  }
  
  var body: some View {
    HStack(spacing: 8) {
      
//      FlashCardStackMiniView(flashCardStack: taskItem.flashCardStack)
//        .scaleEffect(100 / 750)
//        .frame(width: 64, height: 80, alignment: .center)
//        .cardShadow()
        
      
      VStack(alignment: .leading, spacing: 4) {
        
        Text(title)
          .font(.system(size: 18, weight: .medium))
          .foregroundColor(Color("TextMain"))
        
        HStack(alignment: .firstTextBaseline, spacing: 0) {
          Text(String(progress))
            .font(.custom("Din Alternate", size: 20))
          Text("/" + String(max))
            .font(.custom("Din Alternate", size: 14))
            .foregroundColor(Color("TextTertiary"))
          
        }
        .foregroundColor(Color("TextMain"))
      }
      .opacity(isFinished ? 0.2 : 1)
      Spacer()
      
      Image(isFinished ? "bxs-check-circle" :  "arrow-right-line")
        .renderingMode(.template)
        .resizable()
        .frame(width: 36, height: 36, alignment: .center)
        .foregroundColor(isFinished ? Color.green : Color("TextTertiary"))
    }
  }
}

struct TaskItemView_Previews: PreviewProvider {
  static var previews: some View {
    VStack {
      TaskItemView()
      TaskItemView()
    }
  }
}
