import SwiftUI

@main
struct CarSelectorApp: App {
  init() {
    // Perform your initial configuration here
    configureApp()
  }
  
  var body: some Scene {
    WindowGroup {
      ManufacturerListView(viewModel: ManufacturerViewModel())
    }
  }
}

extension CarSelectorApp {
  func configureApp() {
    
    let networkService = NetworkService()
    Dependency.register { networkService as NetworkServiceProtocol }
    
    guard let baseURLString = Bundle.main.object(forInfoDictionaryKey: "baseURL") as? String,
          let baseURL = URL(string: baseURLString),
          let apiKey = Bundle.main.object(forInfoDictionaryKey: "APIKey") as? String else {
        fatalError("Configuration values are missing")
    }
    let apiEndpoints = APIEndpoints(baseURL: baseURL, apiKey: apiKey)
    Dependency.register { apiEndpoints as APIEndpointsProtocol }
  }
}

