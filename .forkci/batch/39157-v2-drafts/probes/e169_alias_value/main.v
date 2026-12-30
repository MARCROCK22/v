pub struct G[T] {
pub mut:
	b Boxed[T]
}

pub struct Box[T] {
pub:
	v T
}

pub type Boxed[T] = Box[T]

fn main() {
	g := G{
		b: Boxed[int]{
			v: 3
		}
	}
	println(g.b.v)
}
