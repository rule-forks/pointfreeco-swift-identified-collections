enum Step {
    case append(Item)
    case insert(Item, at: Int)
    case orAppend(Item)
    case orInsert(Item, at: Int)
    case set(Item?, id: Int)
    case replace(Item, at: Int)
    case rename(String, at: Int)
    case removeID(Int)
    case removeAt(Int)
    case removeRange(Int, Int)
    case removeEven
    case removeOffsets([Int])
    case removeEnds(first: Int, last: Int)
    case removeAll(keeping: Bool)
    case move([Int], to: Int)
    case swap(Int, Int)
    case replaceRange(Int, Int, [Item])
    case sort
    case reverse
    case partition(Int)
    case shuffle(UInt64)
    case reserve(Int)

    init(_ random: inout Random) {
        let item = Item(&random)
        let place = random.number(0...40)
        let other = random.number(0...40)
        switch random.number(0...21) {
        case 0: self = .append(item)
        case 1: self = .insert(item, at: place)
        case 2: self = .orAppend(item)
        case 3: self = .orInsert(item, at: place)
        case 4: self = .set(random.chance(30) ? nil : item, id: item.id)
        case 5: self = .replace(item, at: place)
        case 6: self = .rename(item.name, at: place)
        case 7: self = .removeID(item.id)
        case 8: self = .removeAt(place)
        case 9: self = .removeRange(place, other)
        case 10: self = .removeEven
        case 11: self = .removeOffsets(Step.places(&random))
        case 12: self = .removeEnds(first: random.number(0...3), last: random.number(0...3))
        case 13: self = random.chance(20) ? .removeAll(keeping: random.chance(50)) : .append(item)
        case 14: self = .move(Step.places(&random), to: place)
        case 15: self = .swap(place, other)
        case 16:
            var items: [Item] = []
            for _ in 0..<random.number(0...4) { items.append(Item(&random)) }
            self = .replaceRange(place, other, items)
        case 17: self = .sort
        case 18: self = .reverse
        case 19: self = .partition(random.number(1...4))
        case 20: self = .shuffle(UInt64(random.number(0...1000)))
        default: self = .reserve(random.number(0...100))
        }
    }

    static func places(_ random: inout Random) -> [Int] {
        var places: [Int] = []
        for _ in 0..<random.number(0...6) { places.append(random.number(0...40)) }
        return places
    }
}
