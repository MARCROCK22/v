import other
struct Own { n int = 5 }
fn main() { other.touch() x := Own{} println(x.n) }
