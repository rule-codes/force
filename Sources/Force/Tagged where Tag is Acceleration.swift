public import Quantity

extension Tagged::Tagged where Tag == Acceleration, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Mass.Value<Underlying>) -> Force.Value<Underlying> {
        Force.amount(lhs.underlying * rhs.underlying)
    }
}
