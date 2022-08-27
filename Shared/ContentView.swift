//
//  ContentView.swift
//  Shared
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

enum Tabs {
  case home, community, me
}

struct ContentView: View {
  @State private var tabSelection: Tabs = .home
  
  init() {
    setNavigationBar()
    setScrollView()
  }
  
  
  var body: some View {
 
      TabView(selection: $tabSelection) {
        
        HomeView()
          .tabItem{
            Image("home-6-line")
              .renderingMode(.template)
          }
          .tag(Tabs.home)
         
        CommunityView()
          .tabItem{
            Image("command-line")
              .renderingMode(.template)
          }
          .tag(Tabs.community)
            
        MeView()
          .tabItem {
            Image("user-4-line")
              .renderingMode(.template)
          }
          .tag(Tabs.me)

      }
      
    }
  

}

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
          .preferredColorScheme(.dark)
          .environment(\.managedObjectContext,
                        CloudData.shared.container.viewContext)
  }
}

