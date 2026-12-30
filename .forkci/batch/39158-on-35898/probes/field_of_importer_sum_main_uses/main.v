import mid2

struct Box[T] {
	q T
}

fn main() {
	g := mid2.G[int]{
		b: 'text'
	}
	println(g.b is string)
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
