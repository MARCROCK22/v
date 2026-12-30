pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	b := Box[int]{
		v: 4
	}
	g := G{b}
	println(g.b.v)
}
