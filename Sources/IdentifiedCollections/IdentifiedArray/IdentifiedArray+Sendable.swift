// SAFETY: `id` is an immutable key path, and `_id` is a closure of this module that captures nothing but
// that key path and only reads. Everything else the value holds is copied when it is written while shared.
extension IdentifiedArray: @unchecked Sendable
where ID: Sendable, Element: Sendable {}
