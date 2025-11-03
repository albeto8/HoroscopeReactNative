//
//  HoroscopeWidgetView.swift
//  Horoscope
//
//  Created by Mario Barragán on 03/11/25.
//

import SwiftUI

struct HoroscopeWidgetView: View {
  var entry: Provider.Entry
  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      Text(entry.sign.capitalized)
        .font(.headline)
        .lineLimit(1)
      Text(entry.text)
        .font(.footnote)
        .lineLimit(6)
    }
    .padding()
  }
}
