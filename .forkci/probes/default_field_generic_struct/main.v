struct Box[T] { v T }
fn (b Box[T]) get() T { return b.v }
struct Hold { cb fn () int = fn () int { return Box[int]{4}.get() } }
fn main() { println(Hold{}.cb()) }
