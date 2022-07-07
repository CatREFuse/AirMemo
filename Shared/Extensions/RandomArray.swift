//
//  RandomArray.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/5.
//

import Foundation

func getArrayFromFn<Element>(fn: () -> Element, count: Int) -> [Element] {
  var buffer = [] as [Element]
  for _ in 0..<count {
    buffer.append(fn())
  }
  return buffer
}
