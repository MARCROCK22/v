struct Pt { x int }
type P1 = Pt
type Pos = P1
fn (p Pos) norm() int { return p.x * 2 }
struct Store[T] { items []T first T }
fn (s Store[T]) use[U](u U) string { return '${u.norm()}' }
fn main() {
	s := Store[Pos]{ items: [Pos(P1(Pt{1}))], first: Pos(P1(Pt{20})) }
	for x in s.items { println(s.use(x)) }
	println(s.use(s.first))
}
