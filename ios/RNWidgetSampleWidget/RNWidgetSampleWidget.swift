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
    Task {
      let horoscopeResponse = try? await fetch(sign: currentSign())
      completion(HoroscopeEntry(date: Date(), sign: currentSign(), text: horoscopeResponse?.description ?? "No description"))
    }
  }
  
  func getTimeline(in context: Context, completion: @escaping (Timeline<HoroscopeEntry>) -> Void) {
    let sign = currentSign()
    Task {
      let horoscopeResponse = try? await fetch(sign: sign)
      let now = Date()
      let nextRefresh = Calendar.current.nextDate(
        after: now,
        matching: DateComponents(hour: 0, minute: 5),
        matchingPolicy: .nextTime
      ) ?? now.addingTimeInterval(60 * 60 * 12)

      let entry = HoroscopeEntry(date: now, sign: sign, text: horoscopeResponse?.description ?? "No description")
      completion(Timeline(entries: [entry], policy: .after(nextRefresh)))
    }
  }
  
  private func currentSign() -> String {
    let defaults = UserDefaults(suiteName: AppGroup.identifier)
    return defaults?.string(forKey: "zodiac_sign") ?? "aries"
  }
  
  private func fetch(sign: String) async throws -> HoroscopeResponse? {
    let lower = sign.lowercased()
    //TODO: throw custom errors
    guard let url = URL(string: "https://api.aistrology.beandev.xyz/v1/?sign=\(lower)&day=today") else {
      return nil
    }
    do {
      let (data, _) = try await URLSession.shared.data(from: url)
      let horoscopeResponse = try JSONDecoder().decode([HoroscopeResponse].self, from: data)
      return horoscopeResponse.first
    } catch {
      throw error
    }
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
