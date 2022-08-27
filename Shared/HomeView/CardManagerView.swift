//
//  CardManagerView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/18.
//

import SwiftUI
import CoreData

struct CardManagerView: View {
  
  var stack: StackInHouse
  
  @State var showTypein = false
  
  @Environment(\.managedObjectContext) var viewContext: NSManagedObjectContext
  @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \CardInHouse.update, ascending: false)], animation: .default) var cardInHouse: FetchedResults<CardInHouse>
  
  func removeCard(at offsets: IndexSet) {
    for index: IndexSet.Element in offsets {
      let card = cardInHouse.filter({$0.stack?.id == stack.id})[index]
      viewContext.delete(card)
    }
    try? viewContext.save()
  }
  
  var body: some View {
    List {
      ForEach(cardInHouse.filter { $0.stack == stack }){
        card in
        NavigationLink(destination: { Text("card") }) {
          VStack(alignment: .leading) {
            Text(card.frontContent ?? "N/A")
              .textStyle(TextStyle.三级标题)
              .foregroundColor(Color("TextMain"))
              .lineLimit(1)
            Text(card.backContent ?? "N/A")
              .textStyle(TextStyle.最小辅助)
              .foregroundColor(Color("TextTertiary"))
              .lineLimit(1)
          }
          .padding(8)
          
        }
        
        .listRowSeparator(.hidden)
      }
      .onDelete(perform: removeCard)
    }
    .sheet(isPresented: $showTypein) {
      CardTypeinMarkdownView(stack: stack ,onDismiss: { showTypein = false }

      )
      
    }
    
    .listStyle(PlainListStyle())
    
    .toolbar {
      Button(action: {
        showTypein = true
      }, label: {
        HStack(spacing: 4) {
          Text("添加卡片")
          Image(systemName: "plus.rectangle.portrait.fill")
        }
      })
      .foregroundColor(Color("TintColor"))
    }
    .navigationBarTitle(stack.title ?? "卡片管理")
  }
}

struct CardManagerView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
  }
}
