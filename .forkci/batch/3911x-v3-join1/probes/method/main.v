import mid
import value

fn main() {
	mut g := mid.G[int]{
		b: value.Box[int]{
			v: 3
		}
	}
	println(g.get().v)
	println(g.sum(value.Box[int]{}))
}
