import other
import value { Value }

fn f() (int, Value) { return 1, Value{} }
fn main() { other.touch() _, x := f() println(x.n) }
