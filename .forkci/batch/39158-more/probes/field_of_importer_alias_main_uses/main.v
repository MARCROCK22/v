import mid
import mid2

struct Box[T] {
	q T
}

fn main() {
	g := mid2.G[int]{
		b: mid.A[int]{
			x: 3
		}
	}
	println(g.b.x)
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
