import Foundation

final class DependencyResolver {
  typealias Resolver = () -> Any

  private static let lock = NSRecursiveLock()
  private static var registrations = [String: Resolver]()

  @available(*, unavailable)
  private init() {}

  static func resolve<Service>() -> Service {
    lock.lock()
    defer { lock.unlock() }

    let key = String(reflecting: Service.self)
    guard let service = registrations[key]?() as? Service else {
      fatalError("\(key) has not been added as a resolvable dependency.")
    }
    return service
  }
}

extension DependencyResolver {
  public static func register<Service>(
    _ type: Service.Type = Service.self,
    factory: @escaping Resolver
  ) {
    lock.lock()
    defer { lock.unlock() }

    let key = String(reflecting: type)
    registrations[key] = factory
  }

  public static func purge() {
    lock.lock()
    defer { lock.unlock() }

    registrations.removeAll()
  }
}
