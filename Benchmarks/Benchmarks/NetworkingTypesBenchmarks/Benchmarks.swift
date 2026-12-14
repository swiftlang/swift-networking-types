//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

import Benchmark
import NetworkingTypes

let benchmarks: @Sendable () -> Void = {
    Benchmark.defaultConfiguration.thresholds = [
        .instructions: .init(absolute: [.p90: 100])
    ]

    let portStrings = ["9", "80", "443", "8080", "33435"]

    Benchmark(
        "Port.init-String.Malloc",
        configuration: .init(
            metrics: [.mallocCountTotal],
            scalingFactor: .kilo,
            maxDuration: .seconds(10_000_000),
            maxIterations: 10,
            thresholds: nil
        )
    ) { benchmark in
        for _ in benchmark.scaledIterations {
            for portString in portStrings {
                blackHole(Port(portString))
            }
        }
    }

    Benchmark(
        "Port.init-String.Instructions",
        configuration: .init(
            metrics: [.instructions],
            warmupIterations: 100,
            scalingFactor: .kilo,
            maxDuration: .seconds(10_000_000),
            maxIterations: 1_000
        )
    ) { benchmark in
        for _ in benchmark.scaledIterations {
            for portString in portStrings {
                blackHole(Port(portString))
            }
        }
    }

    let ports: [Port] = [9, 80, 443, 8080, 33435]

    Benchmark(
        "Port.description.Malloc",
        configuration: .init(
            metrics: [.mallocCountTotal],
            scalingFactor: .kilo,
            maxDuration: .seconds(10_000_000),
            maxIterations: 10,
            thresholds: nil
        )
    ) { benchmark in
        for _ in benchmark.scaledIterations {
            for port in ports {
                blackHole(port.description)
            }
        }
    }

    Benchmark(
        "Port.description.Instructions",
        configuration: .init(
            metrics: [.instructions],
            warmupIterations: 100,
            scalingFactor: .kilo,
            maxDuration: .seconds(10_000_000),
            maxIterations: 1_000
        )
    ) { benchmark in
        for _ in benchmark.scaledIterations {
            for port in ports {
                blackHole(port.description)
            }
        }
    }
}
