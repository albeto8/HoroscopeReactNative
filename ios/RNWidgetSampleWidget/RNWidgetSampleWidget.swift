//
//  RNWidgetSampleWidget.swift
//  RNWidgetSampleWidget
//
//  Created by Mario Barragán on 03/11/25.
//

import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
  func placeholder(in context: Context) -> HoroscopeEntry {
    HoroscopeEntry(date: Date(), sign: currentSign(), text: "Loading your stars…")
  }
  
  func getSnapshot(in context: Context, completion: @escaping (HoroscopeEntry) -> Void) {
    fetch(sign: currentSign()) { text in
      completion(HoroscopeEntry(date: Date(), sign: currentSign(), text: text))
    }
  }
  
  func getTimeline(in context: Context, completion: @escaping (Timeline<HoroscopeEntry>) -> Void) {
    let sign = currentSign()
    fetch(sign: sign) { text in
      let now = Date()
      let nextRefresh = Calendar.current.nextDate(
        after: now,
        matching: DateComponents(hour: 0, minute: 5),
        matchingPolicy: .nextTime
      ) ?? now.addingTimeInterval(60 * 60 * 12)
      
      let entry = HoroscopeEntry(date: now, sign: sign, text: text)
      completion(Timeline(entries: [entry], policy: .after(nextRefresh)))
    }
  }
  
  private func currentSign() -> String {
    let defaults = UserDefaults(suiteName: AppGroup.identifier)
    return defaults?.string(forKey: "zodiac_sign") ?? "aries"
  }
  
  private func fetch(sign: String, completion: @escaping (String) -> Void) {
    let lower = sign.lowercased()
    guard let url = URL(string: "https://api.aistrology.beandev.xyz/v1/?sign=\(lower)&day=today") else {
      completion("Bad URL"); return
    }
    
    let task = URLSession.shared.dataTask(with: url) { data, _, error in
      if let error = error {
        completion("Error: \(error.localizedDescription)")
        return
      }
      guard let data = data else {
        completion("Empty response")
        return
      }
      
      if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {
        let candidates = ["horoscope", "text", "prediction", "message"]
        for key in candidates {
          if let val = json[key] as? String, !val.isEmpty {
            completion(val)
            return
          }
        }
        completion(String(describing: json))
      } else if let str = String(data: data, encoding: .utf8), !str.isEmpty {
        completion(str)
      } else {
        completion("No text found")
      }
    }
    task.resume()
  }
}

struct RNWidgetSampleWidget: Widget {
  let kind: String = "HoroscopeWidget"
  
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: Provider()) { entry in
      HoroscopeWidgetView(entry: entry)
    }
    .configurationDisplayName("Daily Horoscope")
    .description("Select your sign in the app to get daily updates.")
    .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
  }
}
