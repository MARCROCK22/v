pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	g := G[int]{
		b: Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
