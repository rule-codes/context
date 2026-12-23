@frozen
public struct Context {

    public private(set) var entries: [Entry]

    public init() {
        entries = []
    }
}

extension Context {

    public subscript<K: Key>(key: K.Type) -> K.Value? {
        get {
            guard let entry = entries.first(where: { $0.key == key }) else { return nil }
            return entry.value as? K.Value
        }
        set {
            let index = entries.firstIndex { $0.key == key }
            switch (index, newValue) {
            case (let index?, let value?): entries[index] = Entry(key: key, value: value)
            case (let index?, nil): entries.remove(at: index)
            case (nil, let value?): entries.append(Entry(key: key, value: value))
            case (nil, nil): break
            }
        }
    }
}
