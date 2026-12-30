import mid
import value

fn main() {
	g := mid.G{
		b: value.Box[int]{
			v: 3
		}
	}
	println(g.b.k + g.b.v)
}
