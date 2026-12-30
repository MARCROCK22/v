import mid
import value

fn main() {
	g := mid.G[int]{
		b: fn (b value.Box[int]) int {
			return b.v
		}
	}
	println(g.b(value.Box[int]{ v: 3 }))
}
