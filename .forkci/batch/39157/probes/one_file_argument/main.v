pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn read(g G[int]) int {
	return g.b.v
}

fn main() {
	println(read(G{ b: Box[int]{ v: 3 } }))
}
