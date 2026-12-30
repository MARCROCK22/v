pub struct G[T] {
pub mut:
	b ?fn (Box[T]) int
}

pub struct Box[T] {
pub:
	v T
}

fn read(b Box[int]) int {
	return b.v
}

fn main() {
	g := G{
		b: read
	}
	if f := g.b {
		println(f(Box[int]{ v: 3 }))
	}
}
