import XCTest

@testable import CarSelectorApp

class MockNetworkService: NetworkServiceProtocol {
  var mockData: Data?
  var mockError: Error?
  
  func fetchData<T: Decodable>(from url: URL) async throws -> T {
    if let error = mockError {
      throw error
    }
    guard let data = mockData else {
      throw NetworkError.invalidResponse
    }
    do {
      let decodedData = try JSONDecoder().decode(T.self, from: data)
      return decodedData
    } catch {
      throw NetworkError.decodingError(error)
    }
  }
}
