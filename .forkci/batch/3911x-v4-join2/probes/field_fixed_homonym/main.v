import mid
import value
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: [value.Box[int]{ v: 3 }, value.Box[int]{}]!
	}
	println(g.b[0].v)
}
