import mid
import value

fn main() {
	g := mid.G{
		b: value.new(3)
	}
	if b := g.b {
		println(b.v)
	}
}
