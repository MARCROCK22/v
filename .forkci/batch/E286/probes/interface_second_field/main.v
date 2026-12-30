pub struct G[T] {
pub mut:
	a T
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
	g := G{
		a: 1
		b: A{
			x: 3
		}
	}
	println(g.a + g.b.get())
}
