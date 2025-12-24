//
//  HomeView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @EnvironmentObject var router: Router
    
    @Query(sort: \SawitForm.date) var items: [SawitForm]
    
    var body: some View {
        VStack {
            if items.isEmpty {
                Text("Belum ada data yang ditambahkan")
                    .font(.bold(size: 20))
                    .foregroundStyle(.white)
            } else {
                ScrollView {
                    LazyVStack {
                        ForEach(items, id: \.persistentModelID) { item in
                            CalculationCardView(
                                item: .init(
                                    place: item.title,
                                    date: item.date,
                                    total: item.totalIncomeNetto
                                )
                            ) {
                                router.navigate(to: .detail(id: item.persistentModelID))
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .navigationTitle("Sawit Tracker")
        .navigationBarTitleDisplayMode(.automatic)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                CircleIconButton(systemName: "plus", size: 2) {
                    router.navigate(to: .editableForm(isEdit: false, id: nil))
                }
            }
        }
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.primaryGreen)
    }
}

#Preview {
    HomeView()
}
