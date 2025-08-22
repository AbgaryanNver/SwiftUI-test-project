import Foundation

@propertyWrapper
public final class Dependency<Service> {
  private lazy var service: Service = DependencyResolver.resolve()

  public init() {}

  public var wrappedValue: Service {
    get { return service }
    set { service = newValue }
  }
}

extension Dependency {
  public static func register(
    _ type: Service.Type = Service.self,
    factory: @escaping () -> Service
  ) {
    DependencyResolver.register(type, factory: factory)
  }
}

extension Dependency where Service == Any {
  public static func purge() {
    DependencyResolver.purge()
  }
}
