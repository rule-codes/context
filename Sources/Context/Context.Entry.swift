extension Context {

    @frozen
    public struct Entry {

        public let key: any Key.Type

        public let value: any Sendable

        internal init<K: Key>(key: K.Type, value: K.Value) {
            self.key = key
            self.value = value
        }
    }
}

extension Context.Entry {

    public var name: String {
        key.name
    }
}
