import mid

struct Box[T] {
	q T
}

fn main() {
	g := mid.G[int]{
		b: 'text'
	}
	println(g.b is string)
}
