import XCTest

@testable import CarSelectorApp

final class ManufacturerViewModelTest: XCTestCase {
  var sut: ManufacturerViewModel!
  
  private var mockNetworkService: MockNetworkService!
  private var mockAPIEndpoints: MockAPIEndpoints!
  
  @MainActor
  override func setUpWithError() throws {
    try super.setUpWithError()
    
    mockNetworkService = MockNetworkService()
    Dependency.register { self.mockNetworkService as NetworkServiceProtocol }
    
    mockAPIEndpoints = MockAPIEndpoints()
    Dependency.register { self.mockAPIEndpoints as APIEndpointsProtocol }
    
    sut = ManufacturerViewModel()
  }
  
  @MainActor
  func testInitialState() {
    XCTAssertEqual(sut.state.currentPage, 0)
    XCTAssertEqual(sut.state.loading, .fetching)
    XCTAssertTrue(sut.state.manufacturers.isEmpty)
  }
  
  @MainActor
  func testFetchManufacturersSuccess() async throws {
    
    let mockResponse = ManufacturerResponse(
      page: 0,
      pageSize: 15,
      totalPageCount: 1,
      wkda: [
        "1": "BMW"
      ]
    )
    let mockData = try JSONEncoder().encode(mockResponse)
    
    mockNetworkService.mockData = mockData
    
    await sut.fetchManufacturers()
    XCTAssertEqual(sut.state.loading, .success)
    XCTAssertEqual(sut.state.currentPage, 1)
    XCTAssertEqual(sut.state.manufacturers.count, 1)
    XCTAssertEqual(sut.state.manufacturers[0].id, "1")
    XCTAssertEqual(sut.state.manufacturers[0].name, "BMW")
  }
  
  // MARK: - Error Cases
  @MainActor
  func testFetchManufacturersNetworkError() async {
    mockNetworkService.mockError = NetworkError.invalidStatusCode(404)
    
    await sut.fetchManufacturers()
    
    XCTAssertEqual(sut.state.loading, .error)
    XCTAssertEqual(sut.state.currentPage, 0)
    XCTAssertTrue(sut.state.manufacturers.isEmpty)
  }
  
  @MainActor
  func testFetchManufacturersDecodingError() async {
    let invalidData = "Invalid JSON Data".data(using: .utf8)!
    mockNetworkService.mockData = invalidData
    
    await sut.fetchManufacturers()
    
    XCTAssertEqual(sut.state.loading, .error)
    XCTAssertEqual(sut.state.currentPage, 0)
    XCTAssertTrue(sut.state.manufacturers.isEmpty)
  }
  
  override func tearDown() {
    sut = nil
    mockNetworkService = nil
    mockAPIEndpoints = nil
    super.tearDown()
  }
}

