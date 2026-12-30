struct Leaf[T] {
	v T
}

struct Empty {}

type Tree[T] = Empty | Leaf[T]

struct G[T] {
	a T
	b Tree[T]
}

fn main() {
	g := G[int]{
		a: 1
		b: Leaf[int]{2}
	}
	if g.b is Leaf[int] {
		println(g.b.v + g.a)
	}
}
