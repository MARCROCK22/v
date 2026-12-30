import mid
import value

struct Box {
	s string
}

fn main() {
	g := mid.G[Box]{
		b: value.Box[Box]{
			v: Box{'x'}
		}
	}
	println(g.b.v.s)
}
