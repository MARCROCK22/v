import mid
import value
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: { 'a': value.Box[int]{ v: 3 } }
	}
	println(g.b['a'].v)
}
