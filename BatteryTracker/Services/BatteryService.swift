//
//  BatteryService.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import UIKit

final class BatteryService {
    
    private let formatter = ISO8601DateFormatter() // сreating formatter is a resource-intensive task, that is created once
    private let urlString = "https://jsonplaceholder.typicode.com/posts"
    private let interval: TimeInterval = 120.0 // 2 min
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid
    private var timer: DispatchSourceTimer?
    
    // MARK: - Public methods

    func startMonitoring() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        startTimer()
        collectAndSendBatteryData() // initial send
    }

    func stopMonitoring() {
        timer?.cancel()
        timer = nil
        UIDevice.current.isBatteryMonitoringEnabled = false
    }
    
    // MARK: - Private methods

    private func startTimer() {
        let queue = DispatchQueue(label: "com.dmitriycr3w.BatteryTracker.timer", qos: .background)
        let source = DispatchSource.makeTimerSource(queue: queue)
        let leeway: DispatchTimeInterval = .seconds(5) // reduce the accuracy of the activation, which allows us to save resources
        source.schedule(deadline: .now() + interval, repeating: interval, leeway: leeway)
        source.setEventHandler { [weak self] in
            self?.collectAndSendBatteryData()
        }
        source.resume()
        timer = source
    }

    private func collectAndSendBatteryData() {
        backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "BatterySend") { [weak self] in
            self?.endBackgroundTask()
        }
        let batteryLevel = UIDevice.current.batteryLevel
        let timestamp = formatter.string(from: Date())
        let batteryData: [String: Any] = [
            "batteryLevel": batteryLevel,
            "timestamp": timestamp,
        ]
        sendData(batteryData)
    }

    private func sendData(_ data: [String: Any]) {
        guard let url = URL(string: urlString) else {
            endBackgroundTask()
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        do {
            let body = try encodeData(data)
            request.httpBody = body
            URLSession.shared.dataTask(with: request) { [weak self] _, response, error in
                if error == nil {
                    print("Sent battery data")
                }
                self?.endBackgroundTask()
            }
            .resume()
        } catch {
            endBackgroundTask()
        }
    }
    
    private func encodeData(_ data: [String: Any]) throws -> Data {
        let jsonData = try JSONSerialization.data(withJSONObject: data)
        // encoding JSON -> Base64 for basic data protection
        let base64String = jsonData.base64EncodedString()
        let wrapper: [String: Any] = ["payload": base64String]
        return try JSONSerialization.data(withJSONObject: wrapper)
    }

    private func endBackgroundTask() {
        guard backgroundTask != .invalid else { return }
        UIApplication.shared.endBackgroundTask(backgroundTask)
        backgroundTask = .invalid
    }
}
