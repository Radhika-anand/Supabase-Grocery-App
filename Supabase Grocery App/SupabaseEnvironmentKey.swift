//
//  SupabaseEnvironmentKey.swift
//  Supabase Grocery App
//
//  Created by Radhika Anand on 22/05/25.
//

import Foundation
import SwiftUI
import Supabase

struct SupabaseEnvironmentKey : EnvironmentKey {
    static var defaultValue: SupabaseClient  = .development
}

extension EnvironmentValues {
    var supabaseClient: SupabaseClient {
        get { self[SupabaseEnvironmentKey.self]}
        set { self[SupabaseEnvironmentKey.self] = newValue }
    }
}
