//
//  AirMemoApp.swift
//  Shared
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

@main
struct AirMemoApp: App {
  
  let CloudDataManager = CloudData.shared
  
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(\.managedObjectContext, CloudDataManager.container.viewContext)
    }
  }
}
