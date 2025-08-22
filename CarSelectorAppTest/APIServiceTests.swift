import XCTest

@testable import CarSelectorApp


class APIServiceTests: XCTestCase {
    var sut: APIEndpointsProtocol!

    override func setUp() {
        super.setUp()
        sut = MockAPIEndpoints()
    }

    func testManufacturersEndpoint() {
      let url = sut.manufacturers(page: 1, pageSize: nil)
        XCTAssertNotNil(url)
        XCTAssertEqual(url?.absoluteString, "https://mockapi.com/v1/car-types/manufacturer?page=1&pageSize=15&wa_key=mock_api_key")
    }

    func testModelsEndpoint() {
      let url = sut.models(for: "BMW", page: 1, pageSize: nil)
        XCTAssertNotNil(url)
        XCTAssertEqual(url?.absoluteString, "https://mockapi.com/v1/car-types/main-types?manufacturer=BMW&page=1&pageSize=15&wa_key=mock_api_key")
    }
}
