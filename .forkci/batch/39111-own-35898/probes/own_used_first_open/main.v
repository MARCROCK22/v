import mid
import value

fn main() {
	h := mid.H[int]{ b: mid.Box[int]{ v: 6 } }
	println('${h.b.v} ${h.b.k}')
	g := mid.G[int]{ b: value.Box[int]{ v: 5 } }
	println('${g.b.v} ${g.b.k}')
}
