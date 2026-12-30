pub struct G[T] {
pub mut:
	b Reader[T]
}

pub interface Reader[T] {
	get() T
}

pub struct A {
pub:
	x int
}

pub fn (a A) get() int {
	return a.x
}

fn main() {
	r := Reader[int](A{
		x: 3
	})
	g := G{
		b: r
	}
	println(g.b.get())
}
