import mid
import value
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: fn (b value.Box[int]) int {
			return b.v
		}
	}
	println(g.b(value.Box[int]{ v: 3 }))
}
