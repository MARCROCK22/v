import mid
import value

fn main() {
	mut g := mid.G[int]{}
	g.b = value.Box[int]{
		v: 4
	}
	println(g.b.v)
}
