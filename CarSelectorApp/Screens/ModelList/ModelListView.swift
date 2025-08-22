import SwiftUI

struct ModelListView<ViewModel>: FeatureView where ViewModel: ModelViewModelProtocol {
  @StateObject var viewModel: ViewModel
  
  @Environment(\.dismiss) private var dismiss
  
  init(viewModel: ViewModel) {
    self._viewModel = .init(wrappedValue: viewModel)
  }
  
  var body: some View {
    NavigationView {
      switch viewModel.state.loading {
      case .error:
        ErrorView(action: { Task { await viewModel.fetchModels(for: viewModel.state.selectedManufacturer.id) }})
        
      case .fetching:
        ProgressView("Loading...")
          .progressViewStyle(CircularProgressViewStyle())
          .foregroundColor(.blue)
          .scaleEffect(1.5)
        
      case .success:
        content
        
      }
    }
    .task {
      await viewModel.fetchModels(for: viewModel.state.selectedManufacturer.id)
    }
  }
  
  @ViewBuilder
  var content: some View {
    List {
      ForEach(viewModel.state.models, id: \.id) { model in
        Text(model.name)
          .font(.headline)
          .multilineTextAlignment(.leading)
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding()
          .contentShape(Rectangle())
          .listRowBackground(
            viewModel.state.models.firstIndex(where: { $0.id == model.id })! % 2 == 0
            ? Color.gray.opacity(0.2)
            : Color.gray.opacity(0.1)
          )
          .onTapGesture {
            viewModel.onModelSelected?(model)
            dismiss()
          }
          .task {
            if model.id == viewModel.state.models.last?.id {
              await viewModel.fetchModels(for: viewModel.state.selectedManufacturer.id)
            }
          }
      }
      
    }
    .navigationTitle(viewModel.state.selectedManufacturer.name)
  }
}

#if DEBUG
#Preview("Success") {
  ModelListView(viewModel: MockModelViewModel(state: .success))
}

#Preview("Error") {
  ModelListView(viewModel: MockModelViewModel(state: .error))
}

#Preview("fetching") {
  ModelListView(viewModel: MockModelViewModel(state: .fetching))
}

private final class MockModelViewModel: ModelViewModelProtocol {
  var state: ModelViewModel.State
  
  var onModelSelected: ((CarModel) -> Void)?
  
  func fetchModels(for manufacturer: String) async {}
  
  init(state: ModelViewModel.State) {
    self.state = state
  }
}

extension ModelViewModel.State {
  static var success: Self {
    .init(loading: .success, selectedManufacturer: .mock(), models: [.init(id: "1", name: "test1"),
                                                                     .init(id: "2", name: "test2"),
                                                                     .init(id: "3", name: "test3"),
                                                                     .init(id: "4", name: "test4"),
                                                                     .init(id: "5", name: "test5"),
                                                                     .init(id: "6", name: "test6"),
                                                                     .init(id: "7", name: "test7"),
                                                                     .init(id: "8", name: "test8"),
                                                                     .init(id: "9", name: "test9"),
                                                                     .init(id: "10", name: "test10"),
                                                                     .init(id: "11", name: "test11"),
                                                                     .init(id: "12", name: "test12"),
                                                                     .init(id: "13", name: "test13")])
  }
  
  static var error: Self {
    .init(loading: .error, selectedManufacturer: .mock())
  }
  
  static var fetching: Self {
    .init(loading: .fetching, selectedManufacturer: .mock())
  }
}
#endif





