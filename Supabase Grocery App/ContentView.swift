//
//  ContentView.swift
//  Supabase Grocery App
//
//  Created by Radhika Anand on 22/05/25.
//

import SwiftUI
import Supabase

struct ContentView: View {
    
    @Environment(\.supabaseClient) private var supabaseClient
    @State private var budgets: [BudgetModel] = []
    
    private func fetchBudget() async {
        do {
            budgets = try await supabaseClient
                .from("budgets")
                .select()
                .execute()
                .value
        } catch {
            print(error)
        }
    }
    
    //Fetch data from supabase tables
    var body: some View {
        List(budgets) { budgets in
            Text(budgets.name)
        }.task {
            await fetchBudget()
        }
    }
}

#Preview {
    ContentView()
        .environment(\.supabaseClient, .development)
}
