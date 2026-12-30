pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
	n int
}

fn main() {
	mut g := G{
		b: Box[int]{
			v: 3
		}
	}
	g.b = Box[int]{
		v: 5
	}
	g.n++
	println(g.b.v + g.n)
}
