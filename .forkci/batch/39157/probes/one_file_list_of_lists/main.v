pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b [][]Box[T]
}

fn main() {
	b := [[Box[int]{
		v: 3
	}]]
	g := G{
		b: b
	}
	println(g.b[0][0].v)
}
