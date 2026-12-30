import mid

fn main() {
	b := [mid.Box[int]{
		v: 3
	}, mid.Box[int]{
		v: 4
	}]!
	g := mid.G{
		b: b
	}
	println(g.b[1].v)
}
