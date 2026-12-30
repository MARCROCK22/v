import mid

fn main() {
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	if b := g.b {
		println(b.v)
	}
}
