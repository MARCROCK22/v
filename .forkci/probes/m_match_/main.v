import other
import value { Value }

fn main() { other.touch() x := match other.touch().len { 0 { Value{ n: 1 } } else { Value{} } } println(x.n) }
