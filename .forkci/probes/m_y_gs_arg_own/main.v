import other
import gm
struct Own { n int = 5 }
fn main() { other.touch() a := gm.Gc[Own]{} println(a.b.t.n) }
