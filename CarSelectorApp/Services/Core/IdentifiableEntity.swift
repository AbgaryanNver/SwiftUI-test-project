protocol IdentifiableEntity: Identifiable, Hashable {
    var id: String { get }
    var name: String { get }
}
