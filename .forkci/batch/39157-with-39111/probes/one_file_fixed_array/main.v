pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b [2]Box[T]
}

fn main() {
	b := [Box[int]{
		v: 3
	}, Box[int]{
		v: 4
	}]!
	g := G{
		b: b
	}
	println(g.b[1].v)
}
