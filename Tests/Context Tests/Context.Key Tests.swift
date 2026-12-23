import Context
import Testing

@Suite
struct `Context.Key Tests` {

    @Test
    func `A key states the name of its value, also behind an existential`() {
        let keys: [any Context.Key.Type] = [Request.self, Customer.self]
        #expect(keys.map { $0.name } == ["request", "customer"])
    }
}
