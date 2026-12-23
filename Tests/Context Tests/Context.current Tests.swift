import Context
import Testing

@Suite
struct `Context.current Tests` {

    @Test
    func `Outside every operation the current context holds nothing`() {
        #expect(Context.current.entries.isEmpty)
    }

    @Test
    func `An inner operation adds to the outer context and gives it back at its end`() {
        Context.with {
            $0[Request.self] = 7
        } operation: {
            Context.with {
                $0[Request.self] = 8
                $0[Attempt.self] = 1
            } operation: {
                #expect(Context.current[Request.self] == 8)
                #expect(Context.current[Attempt.self] == 1)
            }
            #expect(Context.current[Request.self] == 7)
            #expect(Context.current[Attempt.self] == nil)
        }
        #expect(Context.current.entries.isEmpty)
    }

    @Test
    func `An operation returns its result`() async {
        let direct = Context.with {
            $0[Request.self] = 7
        } operation: {
            Context.current[Request.self]
        }
        #expect(direct == 7)
        let suspended = await Context.with {
            $0[Request.self] = 8
        } operation: {
            await Elsewhere().visit()
            return Context.current[Request.self]
        }
        #expect(suspended == 8)
    }

    @Test
    func `Leaving by an error gives the outer context back`() {
        #expect(throws: Refusal()) {
            try Context.with {
                $0[Request.self] = 7
            } operation: { () throws(Refusal) in
                throw Refusal()
            }
        }
        #expect(Context.current.entries.isEmpty)
    }

    @Test
    func `Leaving a suspended operation by an error gives the outer context back`() async {
        await #expect(throws: Refusal()) {
            try await Context.with {
                $0[Request.self] = 7
            } operation: { () async throws(Refusal) in
                await Elsewhere().visit()
                throw Refusal()
            }
        }
        #expect(Context.current.entries.isEmpty)
    }

    @Test
    func `A child task inherits the context and its change stays its own`() async {
        await Context.with {
            $0[Request.self] = 7
        } operation: {
            async let child = Context.with {
                $0[Attempt.self] = 1
            } operation: {
                Context.current
            }
            let inherited = await child
            #expect(inherited[Request.self] == 7)
            #expect(inherited[Attempt.self] == 1)
            #expect(Context.current[Attempt.self] == nil)
        }
    }

    @Test
    func `Each task of a group inherits the context`() async {
        let seen = await Context.with {
            $0[Request.self] = 7
        } operation: {
            await withTaskGroup(of: Int?.self) { group in
                for _ in 0..<3 {
                    group.addTask { Context.current[Request.self] }
                }
                return await group.reduce(into: []) { $0.append($1) }
            }
        }
        #expect(seen == [7, 7, 7])
    }

    @Test
    func `An unstructured task inherits the context and a detached task does not`() async {
        let (unstructured, detached) = await Context.with {
            $0[Request.self] = 7
        } operation: {
            await (
                Task { Context.current[Request.self] }.value,
                Task.detached { Context.current[Request.self] }.value
            )
        }
        #expect(unstructured == 7)
        #expect(detached == nil)
    }
}
