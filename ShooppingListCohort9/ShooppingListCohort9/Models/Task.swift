//
//  Task.swift
//  ShoppingListCohort9
//
//  Created by Lenin Baku Cortez Hernandez on 20/06/26.
//

import Foundation


struct Task: Identifiable {
    let id = UUID()
    let title: String
    var isCompleted: Bool = false
}
