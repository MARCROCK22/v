pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	list := [G{
		b: Box[int]{
			v: 3
		}
	}, G{
		b: Box[int]{
			v: 4
		}
	}]
	println(list[1].b.v)
}
