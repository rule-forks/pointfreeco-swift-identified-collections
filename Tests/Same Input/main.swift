import Foundation
import IdentifiedCollections

Same(
    make: { random in Script(&random) },
    show: { script in "\(script.start) \(script.steps)" },
    causes: [],
    operations: [
        ("edit", { script in script.edited() }),
        ("read", { script in script.read() }),
        ("build", { script in script.built() }),
        ("code", { script in try script.coded() }),
    ]
).run()
