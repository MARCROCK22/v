pub struct G[T] {
pub mut:
	a T
	b []T
}

fn main() {
	g := G[int]{
		a: 1
		b: ['x']
	}
	println(g.a)
}
