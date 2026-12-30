import mid

fn main() {
	g := mid.G{
		a: mid.Box[int]{
			v: 3
		}
	}
	println(g.a.v)
}
