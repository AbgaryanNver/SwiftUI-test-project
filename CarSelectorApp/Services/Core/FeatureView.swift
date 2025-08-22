import SwiftUI

public protocol FeatureView: View {
  associatedtype ViewModel: FeatureViewModel

  @MainActor
  var viewModel: ViewModel { get }

  @MainActor
  init(viewModel: ViewModel)
}

public protocol FeatureViewModel: ObservableObject {
  associatedtype State
  @MainActor var state: State { get }
}
