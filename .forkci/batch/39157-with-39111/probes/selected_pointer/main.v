import mid
import value

fn main() {
	b := &value.Box[int]{
		v: 3
	}
	g := mid.G{
		b: b
	}
	println(g.b.v)
}
