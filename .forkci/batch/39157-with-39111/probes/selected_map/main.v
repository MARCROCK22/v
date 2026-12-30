import mid
import value

fn main() {
	b := {
		'a': value.new(3)
	}
	g := mid.G{
		b: b
	}
	println(g.b['a'].v)
}
