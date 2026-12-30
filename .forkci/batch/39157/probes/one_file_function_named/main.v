pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b fn (Box[T]) int = unsafe { nil }
}

fn read(b Box[int]) int {
	return b.v
}

fn main() {
	g := G{
		b: read
	}
	println(g.b(Box[int]{ v: 3 }))
}
