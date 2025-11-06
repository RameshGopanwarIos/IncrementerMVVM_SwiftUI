//
//  Counter.swift
//  IncrementerAppMVVM
//
//  Created by Ramesh Gopanwar on 06/11/25.
//
import Foundation

struct Counter {
    //counter is responsible for updating the value variable
    var value: Int = 0
    
    var isPremium: Bool = false
    
    mutating func increment() {
        value += 1
        
        //business logic
        if value.isMultiple(of: 3) {
            //premium
            isPremium = true
        } else {
            //not premium
            isPremium = false
        }
    }
    
}


//Counter is a model. we should not expose this to view(contentView), need to take help of vviewModel

