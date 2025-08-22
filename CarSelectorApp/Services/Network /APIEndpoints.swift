import Foundation

protocol APIEndpointsProtocol {  
  func manufacturers(page: Int, pageSize: Int?) -> URL?
  func models(for manufacturer: String, page: Int, pageSize: Int?) -> URL?
}


struct APIEndpoints: APIEndpointsProtocol {
    private let baseURL: URL
    private let apiKey: String
    private let defaultPageSize: Int = 15

    init(baseURL: URL, apiKey: String) {
        self.baseURL = baseURL
        self.apiKey = apiKey
    }

    func manufacturers(page: Int, pageSize: Int?) -> URL? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)
        components?.path.append("/v1/car-types/manufacturer")
        components?.queryItems = [
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "pageSize", value: String(pageSize ?? defaultPageSize)),
            URLQueryItem(name: "wa_key", value: apiKey)
        ]
        return components?.url
    }

   func models(for manufacturer: String, page: Int, pageSize: Int?) -> URL? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)
        components?.path.append("/v1/car-types/main-types")
        components?.queryItems = [
            URLQueryItem(name: "manufacturer", value: manufacturer),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "pageSize", value: String(pageSize ?? defaultPageSize)),
            URLQueryItem(name: "wa_key", value: apiKey)
        ]
        return components?.url
    }
}
