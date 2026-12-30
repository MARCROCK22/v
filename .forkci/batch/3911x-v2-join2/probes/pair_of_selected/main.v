import mid
import value

fn main() {
	g := mid.G[int]{
		b: mid.Pair[int, value.Box[int]]{
			a: 3
			b: value.Box[int]{ v: 4 }
		}
	}
	println('${g.b.a} ${g.b.b.v}')
}
