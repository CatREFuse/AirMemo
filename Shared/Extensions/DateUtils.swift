//
//  DateUtils.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/4.
//

import Foundation

extension Date {
  
  func getDateString(format: String) -> String {
    let df = DateFormatter()
    df.dateFormat = format
    return df.string(from: self)
  }
  
  static func dateDiff(start: Date, end: Date) -> Int {
    // 计算两个日期差，返回相差天数
    
    let format = "yyyy-MM-dd"
    
    let formatter = DateFormatter()
    let calendar = Calendar.current
    formatter.dateFormat = format
    
    // 开始日期
    let startDate = formatter.date(from: start.getDateString(format: format))
    
    // 结束日期
    let endDate = formatter.date(from: end.getDateString(format: format))
    let diff: DateComponents = calendar.dateComponents([.day], from: startDate!, to: endDate!)
    return diff.day!
  }
  
  
}

//print(Date.dateDiff(start: Date(), end: Date(timeIntervalSinceNow: 1280)))


/*
 Wednesday, Sep 12, 2018           --> EEEE, MMM d, yyyy
 09/12/2018                        --> MM/dd/yyyy
 09-12-2018 14:11                  --> MM-dd-yyyy HH:mm
 Sep 12, 2:11 PM                   --> MMM d, h:mm a
 September 2018                    --> MMMM yyyy
 Sep 12, 2018                      --> MMM d, yyyy
 Wed, 12 Sep 2018 14:11:54 +0000   --> E, d MMM yyyy HH:mm:ss Z
 2018-09-12T14:11:54+0000          --> yyyy-MM-dd'T'HH:mm:ssZ
 12.09.18                          --> dd.MM.yy
 10:41:02.112                      --> HH:mm:ss.SSS
 */

