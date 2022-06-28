//
//  ContentView.swift
//  Shared
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI
//import TabBar

enum Tabs {
  case home, community, me
}

struct ContentView: View {
  @State private var tabSelection: Tabs = .home
  
  init() {
    //Use this if NavigationBarTitle is with Large Font
    UINavigationBar.appearance().largeTitleTextAttributes = [
//      .foregroundColor: UIColor(named: "TextMain") ?? UIColor.black,
      .foregroundColor: UIColor(red: 0, green: 0, blue: 0, alpha: 0),
      .font: UIFont(name: "Montserrat-Bold", size: 28) ?? UIFont(name: "Georgia-Bold", size: 28)!]
    
    //Use this if NavigationBarTitle is with displayMode = .inline
    UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor(named: "TextMain") ?? UIColor.black, .font: UIFont(name: "Montserrat-Bold", size: 16) ?? UIFont(name: "Georgia-Bold", size: 16)!]
  }
  
  
  var body: some View {
    NavigationView {
      TabView(selection: $tabSelection) {
        HomeView()
          .tabItem{
            Image("home-6-line")
              .renderingMode(.template)
              .resizable()
            
          }
          .tag(Tabs.home)
          .offset(y: -72)
          
          
        Text("社区")
          .tabItem{
            Image("command-line")
              .renderingMode(.template)
          }
          .tag(Tabs.community)
          .offset(y: -72)
          
        
        Text("我的")
          .tabItem {
            Image("user-4-line")
              .renderingMode(.template)
              .offset(y: -72)
              
            
          }
          .tag(Tabs.me)
        
//          .navigationBarHidden(self.tabSelection == .home)
      }
      //      .preferredColorScheme(.light)
      .navigationTitle(getTitleOfTab(tab: self.tabSelection))
      
    }
    .foregroundColor(Color("TextMain"))
    
    
  }
  
  func getTitleOfTab(tab: Tabs) -> String {
    switch tab {
    case .home: return "AirMemo"
    case .community: return "卡组社区"
    case .me: return "个人信息"
    }
  }
}

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
//      .preferredColorScheme(.dark)
  }
}

