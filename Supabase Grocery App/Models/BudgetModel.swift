//
//  BudgetModel.swift
//  Supabase Grocery App
//
//  Created by Radhika Anand on 23/05/25.
//

import Foundation

struct BudgetModel: Codable, Identifiable {
    //Keys name should be same as supabase tables' columns
    
    var id: Int? // when initially creating budget we don't have id value, so to overcome this, we use optional
    let name: String
    var limit_amount: Double
}
