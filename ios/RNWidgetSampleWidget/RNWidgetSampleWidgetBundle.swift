//
//  RNWidgetSampleWidgetBundle.swift
//  RNWidgetSampleWidget
//
//  Created by Mario Barragán on 03/11/25.
//

import WidgetKit
import SwiftUI

@main
struct RNWidgetSampleWidgetBundle: WidgetBundle {
    var body: some Widget {
        RNWidgetSampleWidget()
        RNWidgetSampleWidgetControl()
        RNWidgetSampleWidgetLiveActivity()
    }
}
