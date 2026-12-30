import mid

fn main() {
	mut g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	g.b = mid.Box[int]{
		v: 5
	}
	g.n++
	println(g.b.v + g.n)
}
