extension Context {

    public protocol Key: SendableMetatype {

        associatedtype Value: Sendable

        static var name: String { get }
    }
}
