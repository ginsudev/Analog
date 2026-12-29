//
//  Date+Extension.swift
//  
//
//  Created by Noah Little on 15/1/2022.
//

import Foundation

extension Date {
    
    private var dateComponents: DateComponents {
        let calendar = Calendar(identifier: .gregorian)
        let dateComponents = calendar.dateComponents([.year, .month, .day, .second, .minute, .hour], from: self)
        return dateComponents
    }
    
    var second: NSInteger {
        return dateComponents.second ?? 0
    }
    
    var minute: NSInteger {
        return dateComponents.minute ?? 0
    }
    
    var hour: NSInteger {
        return dateComponents.hour ?? 0
    }
}
