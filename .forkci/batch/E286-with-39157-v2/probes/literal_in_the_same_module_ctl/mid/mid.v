module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub:
	b Box[T]
}

pub fn run() int {
	g := G{
		b: Box[int]{
			v: 3
		}
	}
	return g.b.v
}
