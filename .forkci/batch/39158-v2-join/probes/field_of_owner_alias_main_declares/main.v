import mid

struct Box[T] {
	q T
}

fn main() {
	g := mid.G[int]{
		b: mid.A[int]{
			x: 3
		}
	}
	println(g.b.x)
}
