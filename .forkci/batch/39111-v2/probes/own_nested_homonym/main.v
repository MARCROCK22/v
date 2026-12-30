import mid
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: mid.Box[mid.Box[int]]{ v: mid.Box[int]{ v: 3 } }
	}
	println(g.b.v.v)
}
