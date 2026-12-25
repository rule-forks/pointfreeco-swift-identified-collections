public protocol _MutableIdentifiedCollection<ID, Element>: _IdentifiedCollection, MutableCollection {
    subscript(id id: ID) -> Element? { get set }
}
