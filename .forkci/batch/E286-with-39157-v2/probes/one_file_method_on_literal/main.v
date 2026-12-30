pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

pub fn (g G[T]) get() T {
	return g.b.v
}

fn main() {
	println(G{ b: Box[int]{ v: 3 } }.get())
}
