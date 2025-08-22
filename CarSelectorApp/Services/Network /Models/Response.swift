protocol Response: Codable {
  var page: Int { get set }
  var pageSize: Int { get set }
  var totalPageCount: Int { get set }
  var wkda: [String: String] { get set }
}

extension Response {
    func fromResponse<T: IdentifiableEntity>(_ transform: (String, String) -> T) -> [T] {
        return wkda.map { transform($0.key, $0.value) }
    }
}
