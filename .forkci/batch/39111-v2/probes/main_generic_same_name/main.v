import mid
import value

struct Box[T] {
	q T
}

fn main() {
	g := mid.G[int]{
		b: value.Box[int]{}
	}
	println('${g.b.k} ${Box[int]{ q: 1 }.q}')
}
