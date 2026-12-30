pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b ?Box[T]
}

fn main() {
	b := ?Box[int](Box[int]{
		v: 3
	})
	g := G{
		b: b
	}
	if c := g.b {
		println(c.v)
	}
}
