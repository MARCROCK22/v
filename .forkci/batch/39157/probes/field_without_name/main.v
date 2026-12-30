import mid

fn main() {
	b := mid.Box[int]{
		v: 4
	}
	g := mid.G{b}
	println(g.b.v)
}
