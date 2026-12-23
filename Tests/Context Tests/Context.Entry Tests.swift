import Context
import Testing

@Suite
struct `Context.Entry Tests` {

    @Test
    func `A walk gives each key with its name and value in the order they were set`() {
        var context = Context()
        context[Attempt.self] = 1
        context[Request.self] = 7
        #expect(context.entries.map(\.name) == ["attempt", "request"])
        #expect(context.entries.map { $0.value as? Int } == [1, 7])
        #expect(context.entries.first?.key == Attempt.self)
    }
}
