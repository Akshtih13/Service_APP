//
//  ServiceDetailsViewModel.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import Foundation
import Combine
import ServicesSampleData

class ServiceDetailsViewModel: ObservableObject {
    
    @Published var service: Service?
    
    init(service: Service? = nil) {
        self.service = service
    }
}
