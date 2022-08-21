//
//  CloundData.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/15.
//
//  准备 CloudKit 存储初始化

import Foundation
import CoreData

struct CloudData {
  static let shared = CloudData()
  
  let container: NSPersistentCloudKitContainer
  
  init(inMemory: Bool = false) {
    container = NSPersistentCloudKitContainer(name: "AirMemoModel")
    if inMemory {
      container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
    }
    container.loadPersistentStores(completionHandler: { _, _ in })
  }
}
