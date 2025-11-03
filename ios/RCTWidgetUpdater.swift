//
//  RCTWidgetUpdater.swift
//  Horoscope
//
//  Created by Mario Barragán on 03/11/25.
//

import Foundation
import WidgetKit
import React

@objc(RCTWidgetUpdater)
class RCTWidgetUpdater: NSObject {
  
  private var userDefaults: UserDefaults? {
    UserDefaults(suiteName: AppGroup.identifier)
  }
  
  @objc func setSign(_ sign: NSString) {
    let preValue = userDefaults?.string(forKey: "zodiac_sign") ?? "no value"
    NSLog("🪄 [RCTHoroscopeBridge] preValue sign: \(preValue)")
    let value = userDefaults?.string(forKey: "zodiac_sign")
    NSLog("🪄 [RCTHoroscopeBridge] setSign called with sign: \(sign)")
    let s = sign.lowercased
    userDefaults?.set(s, forKey: "zodiac_sign")
    userDefaults?.synchronize()
    WidgetCenter.shared.reloadAllTimelines()
    NSLog("✅ [RCTHoroscopeBridge] Saved to UserDefaults and triggered reload.")
  }

  // Expose current saved sign to React Native (Promise-based)
  @objc func getSign(_ resolve: RCTPromiseResolveBlock, rejecter reject: RCTPromiseRejectBlock) {
    let value = userDefaults?.string(forKey: "zodiac_sign")
    // Resolve with the string or nil (undefined in JS if nil)
    resolve(value as NSString?)
  }
}
