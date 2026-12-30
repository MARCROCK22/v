import mid

fn main() {
	g := mid.G{
		b: mid.Either[int](mid.Box[int]{
			v: 3
		})
	}
	if g.b is mid.Box[int] {
		println(g.b.v)
	}
}
