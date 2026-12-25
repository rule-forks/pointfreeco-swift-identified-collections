struct Item: Codable, Hashable, Identifiable, CustomStringConvertible {
    let id: Int
    var name: String

    var description: String { "\(id)\(name)" }
}

extension Item {
    init(_ random: inout Random) {
        self.init(id: random.number(0...30), name: random.pick(["", "a", "b", "é", "zz"]))
    }
}
