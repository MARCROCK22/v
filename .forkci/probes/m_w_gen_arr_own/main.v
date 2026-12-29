import other
import mid
import value { Value, Real, Box, Nums, Ali }

struct Own { n int = 5 }
fn many[T]() []T { return []T{len: 2} }
fn main() { other.touch() mid.touch() if many[Own]()[1].n == 5 { println('ok') } }
