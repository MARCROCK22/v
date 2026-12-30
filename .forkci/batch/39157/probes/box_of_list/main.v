import mid

fn main() {
	g := mid.G{
		b: mid.Box[[]int]{
			v: [3, 4]
		}
	}
	println(g.b.v.len + g.b.v[0])
}
