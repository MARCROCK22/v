import mid
import value

fn main() {
	g := mid.G[int]{
		b: { 'a': value.Box[int]{ v: 3 } }
	}
	println(g.b['a'].v)
}
