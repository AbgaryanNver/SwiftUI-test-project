import SwiftUI

struct ManufacturerListView<ViewModel>: FeatureView where ViewModel: ManufacturerViewModelProtocol {
    @StateObject var viewModel: ViewModel
  
    init(viewModel: ViewModel) {
        self._viewModel = .init(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state.loading {
                case .fetching:
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle())
                        .foregroundColor(.blue)
                        .scaleEffect(1.5)
                  
                case .error:
                    ErrorView(action: { Task { await viewModel.fetchManufacturers() } })
                  
                case .success:
                    content
                  
                }
            }
            .task {
                await viewModel.fetchManufacturers()
            }
            .navigationTitle("Manufacturers")
            .alert(isPresented: $viewModel.state.showAlert) {
              Alert(
                title: Text("Selection"),
                message: Text(viewModel.state.alertMessage ?? ""),
                dismissButton: .default(Text("OK"))
              )
            }
            .navigationDestination(for: Manufacturer.self) { manufacturer in
              ModelListView(viewModel: ModelViewModel(selectedManufacturer: manufacturer, onModelSelected: { model in
                viewModel.state.selectedManufacturer = manufacturer
                viewModel.state.selectedCarModel = model
              }))
            }
        }
    }

    @ViewBuilder var content: some View {
        List {
            ForEach(viewModel.state.manufacturers, id: \.id) { manufacturer in
                NavigationLink(value: manufacturer) {
                    HStack {
                        Image(systemName: "car.fill")
                            .foregroundColor(.black)
                      
                        Text(manufacturer.name)
                            .font(.headline)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                    }
                    .contentShape(Rectangle())
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .listStyle(PlainListStyle())
                .listRowSeparator(.hidden)
                .listRowBackground(
                    viewModel.state.manufacturers.firstIndex(where: { $0.id == manufacturer.id })! % 2 == 0
                        ? Color.gray.opacity(0.2)
                        : Color.gray.opacity(0.1)
                )
        
                .task {
                    if manufacturer.id == viewModel.state.manufacturers.last?.id {
                        await viewModel.fetchManufacturers()
                    }
                }
            }
        }
        .background(Color.white)
        .scrollContentBackground(.hidden)
    }
}

#if DEBUG
#Preview("Success") {
  ManufacturerListView(viewModel: MockManufacturerViewModel(state: .success))
}

#Preview("Error") {
  ManufacturerListView(viewModel: MockManufacturerViewModel(state: .error))
}

#Preview("fetching") {
  ManufacturerListView(viewModel: MockManufacturerViewModel(state: .fetching))
}

private final class MockManufacturerViewModel: ManufacturerViewModelProtocol {
  var state: ManufacturerViewModel.State
  
  func fetchManufacturers() async {}
  func didTapManufacturer(with id: String) {}
  
  init(state: ManufacturerViewModel.State) {
    self.state = state
  }
}

extension ManufacturerViewModel.State {
  static var success: Self {
    .init(loading: .success, manufacturers: [.mock(),
                                             .mock(id: "2", name: "Audi"),
                                             .mock(id: "3"), .mock(id: "4"),
                                             .mock(id: "5", name: "Audi"),
                                             .mock(id: "6"),
                                             .mock(id: "7"),
                                             .mock(id: "8"),
                                             .mock(id: "9"),
                                             .mock(id: "10")])
  }
  
  static var error: Self {
    .init(loading: .error, manufacturers: [.mock(), .mock(id: "2", name: "Audi"), .mock()])
  }
  
  static var fetching: Self {
    .init(loading: .fetching, manufacturers: [.mock(), .mock(id: "2", name: "Audi"), .mock()])
  }
}

extension Manufacturer {
  static func mock(id: String = "1", name: String = "BMW") -> Self {
    .init(id: id, name: name)
  }
}
#endif





