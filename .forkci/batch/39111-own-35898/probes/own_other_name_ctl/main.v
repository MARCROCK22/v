import mid
import value

fn main() {
	g := mid.G[int]{ b: value.Box[int]{ v: 5 } }
	println('${g.b.v} ${g.b.k}')
	h := mid.H[int]{ b: mid.Crate[int]{ v: 6 } }
	println('${h.b.v} ${h.b.k}')
}
