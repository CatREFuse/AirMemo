//
//  CardTypeinMarkdownView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//

import SwiftUI
import Charts
import Alamofire

struct CardTypeinMarkdownView: View {
  
  var stack: StackInHouse
  
  
  @State var text: String = ""
  @State var showSheet = false

  
  var onDismiss: () -> Void
  
  
  var body: some View {
    
    
    NavigationView {
      ZStack {
        
        Color("BgBase").ignoresSafeArea()
        
        VStack {
          
          TextEditorView(text: $text, placeholder: "长按可选择扫描文本")
       
          Spacer()
          
          
          HStack {
            NavigationLink(destination: { SplitWordView( stack: stack,originText: $text, onDismiss: onDismiss) }) {
              HStack {
                Icon("scissors-2-line", size: .large)
                Text("分词挖空")
              }
              .frame(maxWidth: .infinity)
            }
            NavigationLink(destination: { BackTypeinView(stack: stack ,frontText: $text, onDismiss: onDismiss) }) {
              HStack {
                Icon("input-cursor-move", size: .large)
                Text("输入反面")
              }
              .frame(maxWidth: .infinity)
            }
          }
          .disabled(text.isEmpty)
        }
        .padding(24)
        .navigationBarTitle("卡片录入")
        .accentColor(Color("Sky500"))
        
      }
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .navigationBarLeading) {
          Button("取消") {
            onDismiss()
          }
        }
      }
    }
    .onAppear() {
      UITextView.appearance().backgroundColor = .clear
    }
  }
}



struct BackTypeinView: View {
  
  var stack: StackInHouse
  
  @Binding var frontText: String
  @State var backText: String = ""
  var onDismiss: () -> Void
  
  var body: some View {
    VStack {
      TextEditorView(text: $backText, placeholder: "请输入反面内容，长按可选择扫描文本")
        .accentColor(Color("Sky500"))
      Spacer()
      NavigationLink(destination: { CardPreview(stack: stack ,frontText: frontText, backText:  backText,onDismiss: onDismiss) }) {
        Icon("checkbox-circle-fill", size: .xxxxlarge)
          .foregroundColor(backText.isEmpty ? .gray : Color("Sky500"))
      }
      .disabled(backText.isEmpty)
    }
    .accentColor(Color("Sky500"))
    .padding(24)
    .navigationBarTitle("反面录入")
  }
}


struct SplitWordView: View {
  
  var stack: StackInHouse
  
  @Binding var originText: String
  
  var onDismiss: () -> Void
  
  struct JiebaItem: Hashable {
    let index: Int
    let value: String
  }
  
  @State var result: [JiebaItem] = []
  
  @State var tappedIndex: [Bool] = []
  
  @State var showFlex = false
  
  var frontText: String {
    get {
      var buffer = ""
      for i in 0..<result.count {
        buffer += tappedIndex[i] ? String(repeating: "__", count: result[i].value.count) : result[i].value
      }
      return buffer
    }
  }
  
  func updateJieba() {
    struct Response: Decodable {
      let result: [String]
    }
    
    let jiebaURL = "https://api.catrefuse.com/jieba"
    AF.request(jiebaURL, method: .get, parameters: ["origin": originText])
      .responseDecodable(of: Response.self) { res in
        //          print("res: \(res.value?.result)")
        let resultList = res.value?.result ?? [""]
        for (key, value) in resultList.enumerated() {
          result.append(JiebaItem(index: key, value: value))
          tappedIndex.append(false)
          
        }
        showFlex = true
      }
  }
  
  func reset() {
    result = []
    tappedIndex = []
    showFlex = false
  }
  
  var body: some View {
    VStack {
      ScrollView {
      if showFlex {
        FlexView(data: $result) { item in
          VStack {
            if (item.value == " " || item.value == "\n"){
              Circle()
                .foregroundColor(Color("TextMain"))
                .opacity(0.1)
                .frame(width: 8)
              
            } else {
              
              Text(item.value)
                .padding(.horizontal, 6)
                .padding(.vertical, 4)
                .background(tappedIndex[item.index] ? Color("Sky500") : Color("Sky500").opacity(0.1))
                .foregroundColor(tappedIndex[item.index] ? .white : Color("Sky500"))
                .cornerRadius(6)
                .onTapGesture {
                  withAnimation {
                    tappedIndex[item.index].toggle()
                  }
                  
                }
            }
            
          }
        }
      } else { ProgressView() }
      
      Spacer()
      
      }
      NavigationLink(destination: { CardPreview(stack: stack ,frontText: frontText, backText: originText, onDismiss: onDismiss) }) {
        Icon("checkbox-circle-fill", size: .xxxxlarge)
          .foregroundColor(Color("Sky500"))
    }
    }
    .padding(24)
    .navigationBarTitle("分词挖空")
    .onAppear {
      reset()
      updateJieba()
      
    }
    .onDisappear {  }
    .onChange(of: originText, perform: { _ in updateJieba() })
  }
}

struct CardPreview: View {
  
  var stack: StackInHouse
  
  var frontText = "# 正面内容"
  var backText = "### 反面内容"
  var onDismiss: () -> Void
  
  @Environment(\.managedObjectContext) var viewContext
  
  func saveCard() -> Void {
    let new = CardInHouse(context: viewContext)
    new.stack = stack
    new.frontContent = frontText
    new.backContent = backText
    new.id = UUID()
    new.cardState = 0
    new.update = Date()
    try? viewContext.save()
  }
  
  var body: some View {
    ZStack {
      Color("BgBase").ignoresSafeArea()
      VStack {
        CardPreView(frontContent: frontText, backContent: backText)
        Button(action: {
          saveCard()
          onDismiss()
        }) {
        Icon("checkbox-circle-fill", size: .xxxxlarge)
        .foregroundColor(Color("Sky500")) }
      }
    }
    .navigationBarTitle("卡片预览")
  }
  
}



//struct CardTypeinMarkdownView_Previews: PreviewProvider {
//  static var previews: some View {
////    CardTypeinMarkdownView(stack: ,onDismiss: {})
////    CardPreview(onDismiss: {})
//  }
//}
