// Implementations in this file are from the SE-0270 preview package, with minimal changes to work
// with `Foundation.IndexSet` and SwiftUI instead of the proposed `RangeSet` APIs:
//
// https://github.com/apple/swift-se0270-range-set

// ===----------------------------------------------------------*- swift -*-===//
//
// This source file is part of the Swift open source project
//
// Copyright (c) 2020 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// Changed by rule-forks from the original. The changes are in the history of this repository.
//
// ===----------------------------------------------------------------------===//

public import Foundation

extension IdentifiedArray {
    @inlinable
    public mutating func move(fromOffsets source: IndexSet, toOffset destination: Int) {
        let lowerCount = distance(from: self.startIndex, to: destination)
        let upperCount = distance(from: destination, to: self.endIndex)
        _ = self._indexedStablePartition(
            count: lowerCount,
            range: self.startIndex..<destination,
            by: { source.contains($0) }
        )
        _ = self._indexedStablePartition(
            count: upperCount,
            range: destination..<self.endIndex,
            by: { !source.contains($0) }
        )
    }
}

extension IdentifiedArray {
    @inlinable
    public mutating func remove(atOffsets offsets: IndexSet) {
        guard let firstRange = offsets.rangeView.first else {
            return
        }

        var endOfElementsToKeep = firstRange.lowerBound
        var firstUnprocessed = firstRange.upperBound

        for range in offsets.rangeView.dropFirst() {
            let nextLow = range.lowerBound
            while firstUnprocessed != nextLow {
                self.swapAt(endOfElementsToKeep, firstUnprocessed)
                self.formIndex(after: &endOfElementsToKeep)
                self.formIndex(after: &firstUnprocessed)
            }

            firstUnprocessed = range.upperBound
        }

        while firstUnprocessed != endIndex {
            self.swapAt(endOfElementsToKeep, firstUnprocessed)
            self.formIndex(after: &endOfElementsToKeep)
            self.formIndex(after: &firstUnprocessed)
        }

        self.removeSubrange(endOfElementsToKeep..<self.endIndex)
    }
}

extension IdentifiedArray {
    @inlinable
    mutating func _indexedStablePartition(
        count n: Int,
        range: Range<Index>,
        by belongsInSecondPartition: (Index) -> Bool
    ) -> Index {
        if n == 0 { return range.lowerBound }
        if n == 1 {
            return belongsInSecondPartition(range.lowerBound)
                ? range.lowerBound
                : range.upperBound
        }
        let h = n / 2
        let i = index(range.lowerBound, offsetBy: h)
        let j = self._indexedStablePartition(
            count: h,
            range: range.lowerBound..<i,
            by: belongsInSecondPartition
        )
        let k = self._indexedStablePartition(
            count: n - h,
            range: i..<range.upperBound,
            by: belongsInSecondPartition
        )
        return self._rotate(in: j..<k, shiftingToStart: i)
    }

    @discardableResult
    @inlinable
    internal mutating func _rotate(
        in subrange: Range<Index>,
        shiftingToStart middle: Index
    ) -> Index {
        var m = middle
        var s = subrange.lowerBound
        let e = subrange.upperBound

        if s == m { return e }
        if m == e { return s }

        var ret = e
        while true {
            let (s1, m1) = _swapNonemptySubrangePrefixes(s..<m, m..<e)

            if m1 == e {
                if ret == e { ret = s1 }

                if s1 == m { break }
            }

            s = s1
            if s == m { m = m1 }
        }

        return ret
    }

    @inlinable
    internal mutating func _swapNonemptySubrangePrefixes(
        _ lhs: Range<Index>,
        _ rhs: Range<Index>
    ) -> (Index, Index) {
        assert(!lhs.isEmpty)
        assert(!rhs.isEmpty)

        var p = lhs.lowerBound
        var q = rhs.lowerBound
        repeat {
            self.swapAt(p, q)
            self.formIndex(after: &p)
            self.formIndex(after: &q)
        } while p != lhs.upperBound && q != rhs.upperBound
        return (p, q)
    }
}
