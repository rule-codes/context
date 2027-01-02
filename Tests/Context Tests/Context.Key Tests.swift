import Context_Test_Support
import Testing

@Suite
struct `Context.Key Tests` {

    @Test
    func `A key states the name of its value, also behind an existential`() {
        let keys: [any Context.Key.Type] = [Request.self, Customer.self]
        #expect(keys.map { $0.name } == ["request", "customer"])
    }

    @Test
    func `the value set for a key is the one read, until it is removed`() {
        #expect(Context.Laws.subscripting(Request.self, holds: 1))
        #expect(Context.Laws.subscripting(Customer.self, holds: nil))
        #expect(Context.Laws.subscripting(Customer.self, holds: "Ada"))
    }
}
