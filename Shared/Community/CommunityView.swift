//
//  CommunityView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI

struct CommunityView: View {
  
  @State var searchText: String = ""
  
  var body: some View {
    ScrollView {

        
        VStack {
          HStack {
            Text("卡组社区")
              .font(.custom("Montserrat-Bold", size: 28))
            Spacer()
            Image("Avatar")
          }
          
          VStack(spacing: 36) {
            
            // 搜索栏
            HStack {
              Image(systemName: "magnifyingglass")
                .foregroundColor(Color("TextTertiary"))
              TextField("请输入搜索内容" ,text: $searchText)
            }.padding()
              .background(
                Color("BgInput")
              )
              .cornerRadius(4)
            
            // 热门标签栏
            VStack {
              CommunityHeader(title: "热门标签", actionTitle: "查看全部")
              TopSearchView()
              
            }
            
            
            // 近期热门卡组
            VStack(spacing: 16) {
              CommunityHeader(title: "近期热门卡组", actionTitle: "查看全部")
              HStack {
                StackItemLargeView(flashCardStack:
                                    FlashCardStack(
                                      title: "考研英语大纲词汇卡组",
                                      author: "AirMemo 运营小组",
                                      amount: 7224,
                                      price: .free,
                                      updateTime: Date(timeIntervalSinceNow: TimeInterval(-120)),
                                      coverURL: "https://oss.catrefuse.com/img/00HV9t",
                                      description: "对照最新考试大纲更新，附有英美发音和助记图片，列出阅读经典例句。"))
              }
            }
            
            // 可能适合你的卡组
            VStack {
              CommunityHeader(title: "可能适合你的卡组", actionTitle: "查看全部")
            }
            
            // 最新发布
            VStack {
              CommunityHeader(title: "最新发布", actionTitle: "查看全部")
            }
          }
          
          
        }.padding(.horizontal, 24)
      .offset(y: -72)
    }
  }
}

struct CommunityView_Previews: PreviewProvider {
  static var previews: some View {
    CommunityView()
      
    
    ContentView()
  }
}

struct CommunityHeader: View {
  
  var title = "标题"
  var actionTitle: String?
  
  var body: some View {
    HStack {
      Text(title)
        .font(.system(size: 20, weight: .medium, design: .default))
      Spacer()
      if let actionTitle = actionTitle {
        Button(actionTitle, action: {})
          .foregroundColor(Color("TintColor"))
          .font(.system(size: 14, weight: .bold, design: .default))
      }
      
    }
  }
}
