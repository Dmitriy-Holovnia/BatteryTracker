//
//  HomeView.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        Text("Hello, BatteryTracker!")
            .onAppear {
                viewModel.startBatterMonitoring()
            }
    }
}

#Preview {
    HomeView(viewModel: .init(batteryService: BatteryService()))
}
