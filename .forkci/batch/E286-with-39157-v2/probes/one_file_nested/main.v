pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[Box[T]]
}

fn main() {
	g := G{
		b: Box[Box[int]]{
			v: Box[int]{
				v: 3
			}
		}
	}
	println(g.b.v.v)
}
