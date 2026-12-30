pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn make() G[int] {
	return G{
		b: Box[int]{
			v: 3
		}
	}
}

fn main() {
	println(make().b.v)
}
