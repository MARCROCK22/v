import mid { Box, G }

fn main() {
	g := G{
		b: Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
