import other
import mid
struct Own { n int = 5 }
fn zero[T]() T { return T{} }
fn main() { other.touch() println('${zero[Own]().n}${mid.zero[Own]().n}') }
