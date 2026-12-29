import other
import value { Value, Real }

fn both[T](t T) (Value, Real) { return Value{}, Real{} }
fn main() { other.touch() a, b := both(1) if a.n == 7 && b is int { println('ok') } }
