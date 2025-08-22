import SwiftUI

struct ErrorView: View {
  let action: @MainActor () -> Void

  @ViewBuilder
  var body: some View {
    VStack {
      Image(systemName: "exclamationmark.triangle.fill")
          .foregroundColor(.red)
      
      Text("Couldn’t load page")
        .font(.title3)
        .foregroundColor(.black)
        .padding(.top, 8)
      
      Text("We’re having trouble loading this page. Please check your connection and try again.")
        .multilineTextAlignment(.center)
        .padding(.horizontal, 24)
        .font(.caption)
        .foregroundColor(.secondary)
      
      Button("Try again", action: { action() })
        .padding(.top, 8)
    }
  }
}
