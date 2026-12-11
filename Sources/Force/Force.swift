public enum Force {}

extension Force: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1, mass: 1, time: -2) }
}

extension Force {
    public typealias Value<Scalar> = Tagged<Force, Scalar>

    @inlinable
    public static func newtons<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
