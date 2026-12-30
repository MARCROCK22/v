import mid
import value

fn main() {
	g := mid.G{
		b: value.Box[value.Box[int]]{
			v: value.new(3)
		}
	}
	println(g.b.v.v)
}
