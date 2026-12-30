import mid
import value

struct Own {
	s string
}

fn main() {
	g := mid.G[Own]{
		b: value.Box[Own]{
			v: Own{'x'}
		}
	}
	println(g.b.v.s)
}
