//
//  StackManagerView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/15.
//

import SwiftUI

struct StackManagerView: View {
  
  @Environment(\.managedObjectContext) var viewContext
  
  @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \StackInHouse.update, ascending: false)], animation: .default) var stackInHouse: FetchedResults<StackInHouse>
  
  @State var showSheet = false
  
  var body: some View {
    
    
    List{
      
      ForEach(stackInHouse) {
        stack in
        
        NavigationLink(destination: { CardManagerView(stack: stack) }) {
          HStack {
            VStack(alignment: .leading ,spacing: 8) {
              Text(stack.title ?? "")
                .textStyle(TextStyle.三级标题)
                .foregroundColor(Color("TextMain"))
              HStack {
                Text("更新时间:")
                Text(stack.update!.getDateString(format: "MM-dd HH:mm"))
              }
              .textStyle(TextStyle.最小辅助)
              .foregroundColor(Color("TextTertiary"))
            }
            Spacer()
//            Icon("arrow-right-line", size: .xlarge)
//              .foregroundColor(Color("TextTertiary"))
            
          }
          
          .padding(8)
          
        }
        
        .listRowSeparator(.hidden)
       
        

        
      }
      .onDelete(perform: removeStack)
    }
    .listStyle(PlainListStyle())
    .navigationBarTitleDisplayMode(.inline)
    .navigationBarTitle(Text("卡组管理"))
    
   
    .toolbar {
      Button(action: {
        showSheet = true
      }, label: {
        HStack(spacing: 4) {
          Text("增加卡组")
          Image(systemName: "plus.rectangle.portrait.fill")
        }
      })
      .foregroundColor(Color("TintColor"))
    }
    
    .sheet(isPresented: $showSheet) {
      StackAppendView(onDismiss: {showSheet = false})
    }
    
  }
  
  func removeStack(at offsets: IndexSet) {
    
    for index in offsets {
      let stack = stackInHouse[index]
      if let id = stack.id {
        TaskFactory.remove(stackId: id)
      }
      viewContext.delete(stack)
    }
    try? viewContext.save()
  }
}

struct StackManagerView_Previews: PreviewProvider {
  static var previews: some View {
    //        StackManagerView()
    ContentView()
  }
}
