public import Context

extension Context {

    public enum Laws {}
}

extension Context.Laws {

    public static func subscripting<K: Context.Key>(_ key: K.Type, holds value: K.Value) -> Bool where K.Value: Equatable {
        var context = Context()
        context[key] = value
        context[key] = value
        let held = context[key] == value && context.entries.map { $0.name } == [key.name]
        context[key] = nil
        return held && context[key] == nil && context.entries.isEmpty
    }
}
