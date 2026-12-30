import mid

struct Box[T] {
	v T
}

fn main() {
	g := mid.G{
		b: [Box[int]{
			v: 3
		}]
	}
	println(g.b[0].v)
}
