struct Point { x int }
type Pos = Point
fn (p Pos) norm() int { return p.x * 10 }
struct Box[T] { v T }
fn (b Box[T]) use[U](u U) int { return u.norm() }
fn main() { b := Box[Pos]{ v: Pos(Point{4}) } println(b.use(b.v)) }
