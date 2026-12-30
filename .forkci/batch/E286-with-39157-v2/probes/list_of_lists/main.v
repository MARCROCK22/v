import mid

fn main() {
	b := [[mid.Box[int]{
		v: 3
	}]]
	g := mid.G{
		b: b
	}
	println(g.b[0][0].v)
}
