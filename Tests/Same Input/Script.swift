import Foundation
import IdentifiedCollections

struct Script {
    var start: [Item] = []
    var steps: [Step] = []

    init(_ random: inout Random) {
        for _ in 0..<random.number(0...30) { start.append(Item(&random)) }
        for _ in 0..<random.number(1...25) { steps.append(Step(&random)) }
    }

    var array: IdentifiedArrayOf<Item> {
        IdentifiedArray(start, uniquingIDsWith: { old, new in Item(id: old.id, name: old.name + new.name) })
    }

    func edited() -> String {
        var array = self.array
        var lines = ["\(array)"]
        for step in steps {
            let held = array
            let before = Array(held)
            let given = Script.apply(step, to: &array)
            lines.append("\(given) \(Array(array)) \(Array(array.ids))")
            if Array(held) != before { lines.append("a copy changed") }
        }
        return lines.joined(separator: "\n")
    }

    static func apply(_ step: Step, to array: inout IdentifiedArrayOf<Item>) -> String {
        let count = array.count
        func gap(_ place: Int) -> Int { place % (count + 1) }
        func range(_ one: Int, _ two: Int) -> Range<Int> { min(gap(one), gap(two))..<max(gap(one), gap(two)) }
        func offsets(_ places: [Int]) -> IndexSet { IndexSet(count == 0 ? [] : places.map { $0 % count }) }
        switch step {
        case .append(let item): return "\(array.append(item))"
        case .insert(let item, let place): return "\(array.insert(item, at: gap(place)))"
        case .orAppend(let item): return "\(String(describing: array.updateOrAppend(item)))"
        case .orInsert(let item, let place): return "\(array.updateOrInsert(item, at: gap(place)))"
        case .set(let item, let id): array[id: id] = item
        case .replaceRange(let one, let two, let items):
            array.replaceSubrange(range(one, two), with: items)
        case .removeID(let id): return "\(String(describing: array.remove(id: id)))"
        case .removeRange(let one, let two): array.removeSubrange(range(one, two))
        case .removeEven: array.removeAll { $0.id.isMultiple(of: 2) }
        case .removeOffsets(let places): array.remove(atOffsets: offsets(places))
        case .removeEnds(let first, let last):
            array.removeFirst(min(first, array.count))
            array.removeLast(min(last, array.count))
        case .removeAll(let keeping): array.removeAll(keepingCapacity: keeping)
        case .move(let places, let destination): array.move(fromOffsets: offsets(places), toOffset: gap(destination))
        case .sort: array.sort { ($0.name, $0.id) < ($1.name, $1.id) }
        case .reverse: array.reverse()
        case .partition(let divisor): return "\(array.partition { $0.id.isMultiple(of: divisor) })"
        case .shuffle(let seed):
            var generator = Counter(state: seed)
            array.shuffle(using: &generator)
        case .reserve(let capacity): array.reserveCapacity(capacity)
        case .replace, .rename, .removeAt, .swap:
            guard count > 0 else { return "empty" }
            return place(step, in: &array)
        }
        return ""
    }

    static func place(_ step: Step, in array: inout IdentifiedArrayOf<Item>) -> String {
        let count = array.count
        switch step {
        case .replace(let item, let place): array[place % count] = item
        case .rename(let name, let place): array[place % count].name = name
        case .removeAt(let place): return "\(array.remove(at: place % count))"
        case .swap(let one, let two): array.swapAt(one % count, two % count)
        default: break
        }
        return ""
    }
}
