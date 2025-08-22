struct ManufacturerResponse: Response {
  var page: Int
  var pageSize: Int
  var totalPageCount: Int
  var wkda: [String : String]
}
