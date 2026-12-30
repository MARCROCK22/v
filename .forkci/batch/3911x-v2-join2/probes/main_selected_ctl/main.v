import mid
import value { Box }

struct G[T] {
	b Box[T]
}

fn main() {
	assert mid.n() == 9
	g := G[int]{
		b: Box[int]{}
	}
	println(g.b.k)
}
