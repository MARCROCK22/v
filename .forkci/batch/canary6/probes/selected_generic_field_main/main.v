import mid
import value { Box }

struct G[T] {
	b Box[T]
}

fn main() {
	assert mid.f() == 1
	g := G[int]{
		b: Box[int]{}
	}
	println(g.b.k)
}
