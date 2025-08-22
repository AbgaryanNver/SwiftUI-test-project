import Foundation

@testable import CarSelectorApp

class MockAPIEndpoints: APIEndpointsProtocol {
  func manufacturers(page: Int, pageSize: Int?) -> URL? {
    return URL(string: "https://mockapi.com/v1/car-types/manufacturer?page=\(page)&pageSize=\(pageSize ?? 15)&wa_key=mock_api_key")
  }
  
  func models(for manufacturer: String, page: Int, pageSize: Int?) -> URL? {
    return URL(string: "https://mockapi.com/v1/car-types/main-types?manufacturer=\(manufacturer)&page=\(page)&pageSize=\(pageSize ?? 15)&wa_key=mock_api_key")
  }
}
