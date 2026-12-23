import Context

enum Request: Context.Key {
    typealias Value = Int
    static let name = "request"
}

enum Attempt: Context.Key {
    typealias Value = Int
    static let name = "attempt"
}

enum Customer: Context.Key {
    typealias Value = String?
    static let name = "customer"
}

struct Refusal: Swift.Error, Equatable {}

actor Elsewhere {
    func visit() {}
}
