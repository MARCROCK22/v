import mid

struct Box[T] {
	q T
}

fn main() {
	g := mid.G[int]{
		b: 'text'
	}
	println(g.b is string)
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
