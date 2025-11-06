//
//  CounterViewModel.swift
//  IncrementerAppMVVM
//
//  Created by Ramesh Gopanwar on 06/11/25.
//

import Foundation
import SwiftUI
import Combine

//Here, in VM we are creating class instead of struct for counterViewModel --> because we need to conform to observable obj which helps in updating values of properties (notify view to update values of properties)
//
class CounterViewModel: ObservableObject {
    //var objectWillChange: ObservableObjectPublisher
    
    //we are creating instance of counter model, which shouldn't be exposed to outside world -> so using private
    
    //in order to notify the change in value of this counter property, and to make view to display latest value, we use @published property wrapper here
    @Published private var counter: Counter = Counter()
    
    var value: Int {
        counter.value
    }
    
    var premium: Bool {
        counter.isPremium
    }
    func increment() {
        counter.increment()
    }
    
}
