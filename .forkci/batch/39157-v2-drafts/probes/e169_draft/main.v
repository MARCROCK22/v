struct Box[T] {
	v T
}

type Boxed[T] = Box[T]

struct G[T] {
	b Boxed[T]
}

fn main() {
	g := G{
		b: Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
