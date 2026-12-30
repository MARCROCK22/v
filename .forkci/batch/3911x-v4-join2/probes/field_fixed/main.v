import mid
import value

fn main() {
	g := mid.G[int]{
		b: [value.Box[int]{ v: 3 }, value.Box[int]{}]!
	}
	println(g.b[0].v)
}
