import other
import value { Value }

fn o() ?Value { return Value{} }
fn main() { other.touch() x := ?Value(Value{}) y := o() or { return } println('${x?.n}${y.n}') }
