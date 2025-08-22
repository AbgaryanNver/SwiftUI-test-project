import Foundation

enum NetworkError: Error {
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingError(Error)
    case fileNotFound(String)
    case unknown(Error)
}

protocol NetworkServiceProtocol {
  func fetchData<T: Decodable>(from url: URL) async throws -> T
}

final class NetworkService: NetworkServiceProtocol {
    private let urlSession: URLSession
    private let jsonDecoder: JSONDecoder
    
  init(urlSession: URLSession = .shared, jsonDecoder: JSONDecoder = .init()) {
      self.urlSession = urlSession
      self.jsonDecoder = jsonDecoder
  }
  
  func fetchData<T: Decodable>(from url: URL) async throws -> T {
      do {
          let (data, response) = try await urlSession.data(from: url)
          
          guard let httpResponse = response as? HTTPURLResponse else {
              throw NetworkError.invalidResponse
          }
          
          guard (200...299).contains(httpResponse.statusCode) else {
              throw NetworkError.invalidStatusCode(httpResponse.statusCode)
          }
          
          do {
              let decodedData = try jsonDecoder.decode(T.self, from: data)
              return decodedData
          } catch {
              throw NetworkError.decodingError(error)
          }
      } catch {
          throw NetworkError.unknown(error)
      }
  }
}
