//
//  ServicesView.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI
import ServicesSampleData

struct ServicesView: View {
    
    @StateObject private var viewModel = ServicesViewModel()
    @State var selectedService: Service?
    @State var showDetailsScreen: Bool = false
    
    var body: some View {
        ZStack {
            if viewModel.searchResults.isEmpty {
                Text("No services found")
                    .foregroundColor(Color(UIColor.label))
            } else {
                List(viewModel.searchResults) { service in
                    ServiceListItem(model: service)
                        .onTapGesture {
                            selectedService = service
                            showDetailsScreen = true
                        }
                        .listRowSeparator(.hidden)
                }
                .refreshable {
                    Task {
                        await viewModel.refreshServices()
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationDestination(isPresented: $showDetailsScreen) {
            if let data = selectedService {
                navigateToDetails(data)
            }
        }
        .onTapGesture {
            UIApplication.shared.hideKeyboard()
        }
        .navigationTitle("Services")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $viewModel.searchText,
                    placement:.navigationBarDrawer(displayMode: .always),
                    prompt: "Search"
        )
    }
    
    func navigateToDetails(_ data: Service) -> some View {
        ServiceDetailsView(viewMdel: ServiceDetailsViewModel(service: data))
    }
}

#Preview {
    NavigationStack {
        ServicesView()
    }
}

//let dformat = "yyyy-MM-dd'T'HH:mm:ss'Z'"


