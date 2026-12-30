import mid
import value

fn main() {
	b := [value.new(3)]
	g := mid.G{
		b: b
	}
	println(g.b[0].v)
}
