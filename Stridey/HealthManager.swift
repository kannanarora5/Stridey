//
//  HealthManager.swift
//  Stridey


import SwiftUI
import HealthKit

class HealthManager {
    let healthStore = HKHealthStore()

    func requestAuthorization(completion: @escaping (Bool) -> Void) {
        if HKHealthStore.isHealthDataAvailable() {
            let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
            healthStore.requestAuthorization(toShare: nil, read: [stepType]) { success, _ in
                completion(success)
            }
        } else {
            completion(false)
        }
    }

    func getTodayStepCount(completion: @escaping (Int) -> Void) {
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)

        let query = HKStatisticsQuery(quantityType: stepType, quantitySamplePredicate: predicate, options: .cumulativeSum) { _, result, _ in
            var count = 0
            if let quantity = result?.sumQuantity() {
                count = Int(quantity.doubleValue(for: HKUnit.count()))
            }
            DispatchQueue.main.async {
                completion(count)
            }
        }

        healthStore.execute(query)
    }
}


