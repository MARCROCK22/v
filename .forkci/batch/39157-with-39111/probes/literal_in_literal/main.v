import mid

fn main() {
	h := mid.H{
		g: mid.G{
			b: mid.Box[int]{
				v: 3
			}
		}
	}
	println(h.g.b.v)
}
