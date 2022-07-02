//
//  SetNavigationBar.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/1.
//

import Foundation
import SwiftUI

func setNavigationBar() {
  //Use this if NavigationBarTitle is with Large Font
  UINavigationBar.appearance().largeTitleTextAttributes = [
    .foregroundColor: UIColor(red: 0, green: 0, blue: 0, alpha: 0),
    .font: UIFont(name: "Montserrat-Bold", size: 28) ?? UIFont(name: "Georgia-Bold", size: 28)!]
  
  //Use this if NavigationBarTitle is with displayMode = .inline
  UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor(named: "TextMain") ?? UIColor.black, .font: UIFont(name: "Montserrat-Bold", size: 16) ?? UIFont(name: "Georgia-Bold", size: 16)!]
}


func setScrollView() {
  
//  UIScrollView.appearance().backgroundColor = UIColor(named: "BgBase")
  
}
