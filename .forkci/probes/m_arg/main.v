import other
import value { Value }

fn f(v Value) int { return v.n }
fn main() { other.touch() println(f(Value{})) }
