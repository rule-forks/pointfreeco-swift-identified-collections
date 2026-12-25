import Foundation
import IdentifiedCollections

extension Script {
    func read() -> String {
        let array = self.array
        let parts = Mirror(reflecting: array).children.map { "\($0.value)" }
        var lines = ["\(array.count) \(array.elements)", array.debugDescription, "\(parts)"]
        for id in -1...31 {
            lines.append("\(String(describing: array[id: id])) \(String(describing: array.index(id: id)))")
        }
        lines.append("\(array.contains(Item(id: 3, name: "")))")
        lines.append("\(array.filter { $0.id > 9 })")
        lines.append("\(Array(array.dropFirst(2))) \(Array(array.reversed()))")
        lines.append("\(array == IdentifiedArray(uniqueElements: array.elements)) \(array == [])")
        lines.append("\(Set([array, array]).count)")
        return lines.joined(separator: "\n")
    }

    func built() -> String {
        let array = self.array
        let slice = IdentifiedArray(uniqueElements: array.prefix(5))
        let byName = IdentifiedArray(start, id: \.name, uniquingIDsWith: { old, _ in old })
        let empty = IdentifiedArray<String, Item>(id: \.name)
        let boxed = start.map { Identified($0, id: \.name) }
        return "\(slice) \(byName) \(Array(byName.ids)) \(empty) \(boxed.map(\.id)) \(array + slice)"
    }

    func coded() throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        let text = String(decoding: try encoder.encode(array), as: UTF8.self)
        do {
            let back = try JSONDecoder().decode(IdentifiedArrayOf<Item>.self, from: encoder.encode(start))
            return "\(text) \(back)"
        } catch {
            throw Refusal(given: [text], error: error)
        }
    }
}
