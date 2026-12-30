pub struct G[T] {
pub mut:
	b ?Reader[T]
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
		b: A{
			x: 3
		}
	}
	if r := g.b {
		println(r.get())
	}
}
