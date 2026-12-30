import mid

fn main() {
	b := [mid.Box[mid.Box[int]]{
		v: mid.Box[int]{
			v: 3
		}
	}]
	g := mid.G{
		b: b
	}
	println(g.b[0].v.v)
}
