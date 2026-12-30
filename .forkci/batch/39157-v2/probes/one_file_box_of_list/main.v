pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[[]T]
}

fn main() {
	g := G{
		b: Box[[]int]{
			v: [3, 4]
		}
	}
	println(g.b.v.len + g.b.v[0])
}
