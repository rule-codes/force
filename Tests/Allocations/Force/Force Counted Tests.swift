#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Force
    import Testing

    extension Allocations {
        @Test func `Force.newtons(_:)`() {
            Self.record("Force.newtons(_:)", expected: 0) {
                Benchmark.consume(Force.newtons(6.0))
            }
        }

        @Test func `Tagged::Tagged.*(_:_:)`() {
            let mass = Mass.kilograms(2.0)
            let acceleration = Acceleration.amount(3.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(mass * acceleration)
                Benchmark.consume(acceleration * mass)
            }
        }

        @Test func `Tagged::Tagged./(_:_:)`() {
            let force = Force.newtons(6.0)
            let mass = Mass.kilograms(2.0)
            let acceleration = Acceleration.amount(3.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(force / mass)
                Benchmark.consume(force / acceleration)
            }
        }
    }
#endif
