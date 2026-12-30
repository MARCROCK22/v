import mid
import value
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: value.Box[value.Box[value.Box[int]]]{ v: value.Box[value.Box[int]]{ v: value.Box[int]{ v: 3 } } }
	}
	println(g.b.v.v.v)
}
