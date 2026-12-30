import mid
import value

fn main() {
	g := mid.G[int]{
		b: value.Box[int]{ v: 3 }
	}
	println((g.b or { value.Box[int]{} }).v)
}
