import mid

fn main() {
	g := mid.G{
		b: fn () mid.Box[int] {
			return mid.Box[int]{
				v: 3
			}
		}
	}
	println(g.b().v)
}
