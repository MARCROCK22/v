import mid

fn main() {
	g := mid.G{
		b: {
			'a': mid.Box[int]{
				v: 3
			}
		}
	}
	println(g.b['a'].v)
}
