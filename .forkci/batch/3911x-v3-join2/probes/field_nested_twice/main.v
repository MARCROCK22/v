import mid
import value

fn main() {
	g := mid.G[int]{
		b: value.Box[value.Box[value.Box[int]]]{ v: value.Box[value.Box[int]]{ v: value.Box[int]{ v: 3 } } }
	}
	println(g.b.v.v.v)
}
