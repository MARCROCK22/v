pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Either[T]
}

pub struct Nothing[T] {}

pub type Either[T] = Box[T] | Nothing[T]

fn main() {
	g := G{
		b: Either[int](Box[int]{
			v: 3
		})
	}
	if g.b is Box[int] {
		println(g.b.v)
	}
}
