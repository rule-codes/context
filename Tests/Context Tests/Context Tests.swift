import Context
import Testing

@Suite
struct `Context Tests` {

    @Test
    func `A new context holds nothing`() {
        let context = Context()
        #expect(context[Request.self] == nil)
        #expect(context.entries.isEmpty)
    }

    @Test
    func `A value that was set is read back by its key`() {
        var context = Context()
        context[Request.self] = 7
        #expect(context[Request.self] == 7)
        #expect(context.entries.count == 1)
    }

    @Test
    func `Setting a key again replaces its value in place`() {
        var context = Context()
        context[Request.self] = 7
        context[Attempt.self] = 1
        context[Request.self] = 8
        #expect(context[Request.self] == 8)
        #expect(context.entries.map(\.name) == ["request", "attempt"])
    }

    @Test
    func `Setting nil removes the value and leaves the others`() {
        var context = Context()
        context[Request.self] = 7
        context[Attempt.self] = 1
        context[Request.self] = nil
        #expect(context[Request.self] == nil)
        #expect(context[Attempt.self] == 1)
        #expect(context.entries.count == 1)
    }

    @Test
    func `Removing an absent value changes nothing`() {
        var context = Context()
        context[Attempt.self] = 1
        context[Request.self] = nil
        #expect(context.entries.map(\.name) == ["attempt"])
    }

    @Test
    func `Two keys with values of one type do not meet`() {
        var context = Context()
        context[Request.self] = 7
        context[Attempt.self] = 1
        #expect(context[Request.self] == 7)
        #expect(context[Attempt.self] == 1)
    }

    @Test
    func `A present value that is itself nil differs from an absent one`() {
        var context = Context()
        #expect(context[Customer.self] == .none)
        context[Customer.self] = .some(nil)
        #expect(context[Customer.self] == .some(nil))
        #expect(context.entries.count == 1)
    }

    @Test
    func `A change to a copy leaves the first unchanged`() {
        var first = Context()
        first[Request.self] = 7
        var copy = first
        copy[Request.self] = 8
        copy[Attempt.self] = 1
        #expect(first[Request.self] == 7)
        #expect(first[Attempt.self] == nil)
        #expect(copy[Request.self] == 8)
    }
}
