//
//  TopSearch.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/30.
//

import Foundation

class TopSearchModel: ObservableObject {
  @Published var topSearchItems: [String]
  
  init() {
    self.topSearchItems = ["高考", "考研应用", "考研政治", "马原", "教师资格证", "唐诗宋词", "设计史论"]
  }
}
