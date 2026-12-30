import mid

fn main() {
	b := ?mid.Box[int](mid.Box[int]{
		v: 3
	})
	g := mid.G{
		b: b
	}
	if c := g.b {
		println(c.v)
	}
}
