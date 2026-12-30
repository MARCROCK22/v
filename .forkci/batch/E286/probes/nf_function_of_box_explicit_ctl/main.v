pub struct G[T] {
pub mut:
	b fn (Box[T]) int = unsafe { nil }
}

pub struct Box[T] {
pub:
	v T
}

fn read(b Box[int]) int {
	return b.v
}

fn main() {
	g := G[int]{
		b: read
	}
	println(g.b(Box[int]{ v: 3 }))
}
