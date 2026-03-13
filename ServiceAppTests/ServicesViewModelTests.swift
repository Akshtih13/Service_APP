//
//  ServicesViewModelTests.swift
//  ServiceAppTests
//
//  Created by akshith kumar on 13/03/26.
//

import XCTest
import Combine
import ServicesSampleData
@testable import ServiceApp

final class ServicesViewModelTests: XCTestCase {
    
    var viewModel: ServicesViewModel!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        viewModel = ServicesViewModel()
        cancellables = []
    }
    
    override func tearDown() {
        viewModel = nil
        cancellables = nil
        super.tearDown()
    }
    
    // MARK: - Search
    
    func test_search_withValidTitle_returnsMatchingResults() {
        let expectation = expectation(description: "Search by title")
        guard let firstService = viewModel.services.first else { return }
        
        viewModel.searchText = firstService.title
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            XCTAssertTrue(self.viewModel.searchResults.contains(where: { $0.title == firstService.title }))
            expectation.fulfill()
        }
        waitForExpectations(timeout: 1.0)
    }
    
    func test_search_withInvalidQuery_returnsEmptyResults() {
        let expectation = expectation(description: "No results")
        
        viewModel.searchText = "AAAAAAAAAAA"
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            XCTAssertTrue(self.viewModel.searchResults.isEmpty)
            expectation.fulfill()
        }
        waitForExpectations(timeout: 1.0)
    }
    
    func test_search_isCaseInsensitive() {
        let expectation = expectation(description: "Case insensitive")
        guard let firstService = viewModel.services.first else { return }
        
        viewModel.searchText = firstService.title.uppercased()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            XCTAssertFalse(self.viewModel.searchResults.isEmpty)
            expectation.fulfill()
        }
        waitForExpectations(timeout: 1.0)
    }
    
    func test_search_clearingText_returnsAllServices() {
        let expectation = expectation(description: "Clear search")
        
        viewModel.searchText = "AAAAAASBBBB"
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.viewModel.searchText = ""
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                XCTAssertEqual(self.viewModel.searchResults.count, self.viewModel.services.count)
                expectation.fulfill()
            }
        }
        waitForExpectations(timeout: 2.0)
    }
    
    // MARK: - Refresh
    
    @MainActor
    func test_refresh_isRefreshingTrueWhileRefreshing() async {
        let task = Task { await self.viewModel.refreshServices() }
        try? await Task.sleep(nanoseconds: 100_000_000)
        XCTAssertTrue(viewModel.isRefreshing)
        await task.value
    }
    
    @MainActor
    func test_refresh_isRefreshingFalseAfterCompletion() async {
        await viewModel.refreshServices()
        XCTAssertFalse(viewModel.isRefreshing)
    }
}
