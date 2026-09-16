//
//  StepsModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//
import Foundation
import SwiftData

@Model
class Step {
    var name : String
    var timer : Timer
    var info : String?
    
    init(
        name : String,
        timer : Timer,
        info : String? = " "
    ){
        self.name = name
        self.timer = timer
        self.info = info
    }
}


