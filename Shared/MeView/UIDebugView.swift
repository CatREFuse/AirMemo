//
//  UIDebugView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/21.
//

import SwiftUI
import AlertToast
import Alamofire
import CoreData

struct UIDebugView: View {
  
  @State var showToast = false
  @State var showText: String = "运行完毕"
  @State var state: RespiratoryState = .fit
  
  var body: some View {
    ScrollView {
      VStack(spacing: 16) {
        HStack(spacing: 16) {
          
          Button(action: {
            DemoDataLoader().loadDemo()
            showText = "✅ 加载卡组完毕"
            showToast = true
          }) {
            ToolItem(iconName: "bx-down-arrow-alt", title: "载入卡组")
          }
          
          Button(action: {
            TaskFactory().generateTask()
            showText = "✅ 已重新生成任务"
            showToast = true
          }) {
            ToolItem(iconName: "bx-history", title: "重新生成任务")
          }
        }
        HStack(spacing: 16) {
          NavigationLink(destination: RPMView(respiratoryState: $state,debugMode: true)) {
            ToolItem(iconName: "user-4-line", title: "呼吸调试")
          }
        }
      }
      .padding(16)
    }
    .navigationBarTitleDisplayMode(.inline)
    .navigationBarTitle(Text("UI 调试工具"))
    .background(Color("BgBase"))
    .toast(isPresenting: $showToast) {
      
      AlertToast(displayMode: .banner(.pop), type: .regular, title: showText, style: .style(backgroundColor: Color("BgCard")))
      
    }
  }
  

}


struct UIDebugView_Previews: PreviewProvider {
  static var previews: some View {
    MeView()
  }
}
struct ToolItem: View {
  var iconName = "terminal-fill"
  var title = "调试工具"
  var body: some View {
    HStack {
      VStack(alignment: .leading) {
        Icon(iconName, size: .xlarge)
        Text(title).textStyle(TextStyle.三级标题)
        
      }
      Spacer()
    }
    .padding(16)
    .background(Color("BgCard"))
    .foregroundColor(Color("TextMain"))
    .cornerRadius(16)
    
  }
}




class DemoJsonModel: Encodable, Decodable {
  var index: String
  var frontContent: String
  var backContent: String
}

class DemoDataLoader {
  
  let demoLoadedKey = "demoLoadedKey"
  let demoURL = "https://cdn.catrefuse.com/cardsDemo.json"
  init() {}
  
  func loadDemo() {
    AF.request(demoURL, method: .get)
      .responseDecodable(of: [DemoJsonModel].self) { res in
        let demo = res.value ?? []
        
        let viewContext = CloudData.shared.container.viewContext
        
        let newStack = StackInHouse(context: viewContext)
        newStack.title = "设计心理学"
        newStack.id = UUID()
        newStack.update = Date()
        
        try? viewContext.save()
        
        for item in demo {
          let newCard = CardInHouse(context: viewContext)
          newCard.update = Date()
          newCard.count = 0
          newCard.cardState = 0
          newCard.frontContent = item.frontContent
          newCard.backContent = item.backContent
          newCard.id = UUID()
          newCard.stack = newStack
          
        }
        try? viewContext.save()
   
        
      }
  }
    
}

