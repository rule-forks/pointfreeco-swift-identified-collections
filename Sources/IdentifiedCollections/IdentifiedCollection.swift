public protocol _IdentifiedCollection<ID, Element>: Swift.Collection {
    associatedtype ID: Hashable

    associatedtype IDs: Swift.Collection<ID>

    var ids: IDs { get }

    subscript(id id: ID) -> Element? { get }
}
