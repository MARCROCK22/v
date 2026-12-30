import mid

fn main() {
	f := fn () int {
		g := mid.G{
			b: mid.Box[int]{
				v: 3
			}
		}
		return g.b.v
	}
	println(f())
}
