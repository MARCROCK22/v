import mid
import value

fn main() {
	g := mid.G{
		b: fn (b value.Box[int]) int {
			return b.v
		}
	}
	println(g.b(value.new(3)))
}
