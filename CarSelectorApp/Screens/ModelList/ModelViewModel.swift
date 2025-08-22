import Combine
import Foundation
import SwiftUI

@MainActor
protocol ModelViewModelProtocol: FeatureViewModel {
  var state: ModelViewModel.State { get }
  var onModelSelected: ((CarModel) -> Void)? { get }
  
  func fetchModels(for manufacturer: String) async
}

@MainActor
final class ModelViewModel: ModelViewModelProtocol {
  struct State {
    enum Loading {
      case error
      case fetching
      case success
    }
    
    var loading: Loading
    let selectedManufacturer: Manufacturer
    var models: [CarModel] = []
    var currentPage = 0
  }
  
  @Dependency var networkService: NetworkServiceProtocol
  @Dependency var apiEndpoints: APIEndpointsProtocol
  
  @Published var state: State
  
  var onModelSelected: ((CarModel) -> Void)?
  
  init(selectedManufacturer: Manufacturer, onModelSelected: ((CarModel) -> Void)?) {
    self.state = .init(loading: .fetching, selectedManufacturer: selectedManufacturer)
    self.onModelSelected = onModelSelected
  }
  
  func fetchModels(for manufacturer: String) async {
    do {
      if state.currentPage == 0 {
        state.loading = .fetching
      }
      let url = apiEndpoints.models(for: manufacturer, page: state.currentPage, pageSize: nil)
      guard let url = url else { throw URLError(.badURL) }
      async let request: CarModelResponse = networkService.fetchData(from: url)
      async let delay: () = Task.sleep(nanoseconds: UInt64(0.5 * 1_000_000_000))
      
      let (response, _) = try await (request, delay)

      let carModels: [CarModel] = response.fromResponse { CarModel(id: $0, name: $1) }

      state.models.append(contentsOf: carModels)
      state.currentPage += 1
      state.loading = .success
      
    } catch is CancellationError {
    } catch  {
      state.loading = .error
    }
  }
}


