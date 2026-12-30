import mid
import value

fn main() {
	g := mid.G[int]{
		b: [value.Box[value.Box[int]]{ v: value.Box[int]{ v: 3 } }]
	}
	println(g.b[0].v.v)
}
