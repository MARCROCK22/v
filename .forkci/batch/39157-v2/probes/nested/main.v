import mid

fn main() {
	g := mid.G{
		b: mid.Box[mid.Box[int]]{
			v: mid.Box[int]{
				v: 3
			}
		}
	}
	println(g.b.v.v)
}
