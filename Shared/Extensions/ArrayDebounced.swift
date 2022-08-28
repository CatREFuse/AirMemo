//
//  ArrayDebounced.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/28.
//

import Foundation


extension Array {
  static func debouceArray<T: Equatable>(_ arr: [T], tolerance: Int) -> [T] {
    
    // 数组消抖
    
    var result = [] as [T]
    var flag = arr[0]
    var lastFlag = arr[0]
    var buffer = [] as [T]
    var count = 1
    
    for (_, element) in arr.enumerated() {
      
      
      // 记录到变化
      if element != flag {
        // 如果 count >= tolerant，则承认这一串，把 buffer 存入 result
        if count > tolerance {
          result.append(contentsOf: buffer)
          buffer.removeAll()
          lastFlag = flag
          flag = element
          
        }
        // 如果 count < tolerant, 则不承认，把 buffer 重置为上一个 flag
        else {
          buffer = buffer.map { _ in lastFlag }
          flag = element
          
        }
        count = 1
      }
      // 没有变化，则继续追加缓存
      
      buffer.append(element)
      
      
      // 更新计数
      count += 1
    }
    result.append(contentsOf: buffer)
    
    return result
  }
}



extension Array where Element: Equatable{
  func debounced(tolerance: Int = 3) -> [Element] {
    return Array.debouceArray(self, tolerance: tolerance)
  }
}

