import mid

fn main() {
	b := {
		'a': mid.Box[int]{
			v: 3
		}
	}
	g := mid.G{
		b: b
	}
	println(g.b['a'].v)
}
