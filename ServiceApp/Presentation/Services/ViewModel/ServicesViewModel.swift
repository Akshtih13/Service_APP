//
//  ServicesViewModel.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//
import Foundation
import Combine
import ServicesSampleData

class ServicesViewModel: ObservableObject {
    
    @Published var services: [Service] = []
    @Published var searchResults: [Service] = []
    @Published var isLoading: Bool = false
    @Published var searchText: String = ""
    @Published var isRefreshing: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        fetchServices()
        setUpSearch()
    }
    
}

extension ServicesViewModel {
    private func fetchServices() {
        services = SampleData.generateServices()
    }
    
    private func setUpSearch() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] searchText in
                self?.fetchSearchResults(searchText: searchText)
            }
            .store(in: &cancellables)
    }
    
    private func fetchSearchResults(searchText: String) {
        var data: [Service] = services
        if !searchText.isEmpty {
            data = data.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText) ||
                $0.customerName.localizedCaseInsensitiveContains(searchText) ||
                $0.location.localizedCaseInsensitiveContains(searchText)
            }
        }
        searchResults = data
    }
    
    @MainActor
    func refreshServices() async {
        isRefreshing = true
        try? await Task.sleep(nanoseconds: 2_500_000_000)
        fetchServices()
        setUpSearch()
        isRefreshing = false
    }
}

enum Icons {
    static let clock: String = "clock_ic"
    static let profile: String = "profile_ic"
    static let location: String = "location_ic"
    static let note: String = "note_ic"
    static let doc: String = "document_ic"
}
