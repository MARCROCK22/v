import mid as m

fn main() {
	g := m.G{
		b: m.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
