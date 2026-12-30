pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b []Box[Box[T]]
}

fn main() {
	b := [Box[Box[int]]{
		v: Box[int]{
			v: 3
		}
	}]
	g := G{
		b: b
	}
	println(g.b[0].v.v)
}
