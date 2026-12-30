struct Box[T] {
	v T
}

struct G[T] {
	b Box[T]
}

fn main() {
	g := G{
		b: Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
