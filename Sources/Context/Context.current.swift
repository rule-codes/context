internal import _Concurrency

extension Context {

    public static var current: Context {
        bound
    }

    @TaskLocal
    private static var bound = Context()

    public static func with<T, E: Swift.Error>(
        _ change: (inout Context) -> Void,
        operation: () throws(E) -> T
    ) throws(E) -> T {
        var context = current
        change(&context)
        let result: Result<T, E> = $bound.withValue(context) {
            do throws(E) {
                return .success(try operation())
            } catch {
                return .failure(error)
            }
        }
        switch result {
        case .success(let value): return value
        case .failure(let error): throw error
        }
    }

    nonisolated(nonsending)
        public static func with<T, E: Swift.Error>(
            _ change: (inout Context) -> Void,
            operation: nonisolated(nonsending) () async throws(E) -> T
        ) async throws(E) -> T
    {
        var context = current
        change(&context)
        let result: Result<T, E> = await $bound.withValue(context) {
            do throws(E) {
                return .success(try await operation())
            } catch {
                return .failure(error)
            }
        }
        switch result {
        case .success(let value): return value
        case .failure(let error): throw error
        }
    }
}
