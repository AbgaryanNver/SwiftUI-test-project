import Combine
import Foundation

@MainActor
protocol ManufacturerViewModelProtocol: FeatureViewModel {
  var state: ManufacturerViewModel.State { get set }
  
  func fetchManufacturers() async
}

@MainActor
final class ManufacturerViewModel: ManufacturerViewModelProtocol {
  struct State {
    enum Loading {
      case error
      case fetching
      case success
    }
    
    var loading: Loading
    var manufacturers: [Manufacturer] = []
    var currentPage = 0
    
    var showAlert = false
    var selectedManufacturer: Manufacturer?
    var selectedCarModel: CarModel? {
      didSet {
        showAlert = selectedCarModel != nil
      }
    }
    var alertMessage: String? {
      [selectedManufacturer?.name, selectedCarModel?.name].compactMap { $0 }.joined(separator: ", ")
    }
  }
  
  @Dependency var networkService: NetworkServiceProtocol
  @Dependency var apiEndpoints: APIEndpointsProtocol

  @Published var state: State
  
  init(state: State = .init(loading: .fetching)) {
    self.state = state
  }
  
  func fetchManufacturers() async {
    do {
      if state.currentPage == 0 {
        state.loading = .fetching
      }
      let url = apiEndpoints.manufacturers(page: state.currentPage, pageSize: nil)
      guard let url = url else { throw URLError(.badURL) }

      let manufacturerResponse: ManufacturerResponse = try await networkService.fetchData(from: url)
      
      let newManufacturers: [Manufacturer] = manufacturerResponse.fromResponse { Manufacturer(id: $0, name: $1) }

      state.manufacturers.append(contentsOf: newManufacturers)
      state.currentPage += 1
      state.loading = .success
    } catch is CancellationError {
    } catch  {
      state.loading = .error
    }
  }
}



