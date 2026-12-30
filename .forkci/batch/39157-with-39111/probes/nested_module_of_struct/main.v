import deep.mid

fn main() {
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
