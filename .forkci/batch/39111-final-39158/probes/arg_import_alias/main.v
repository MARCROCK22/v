import mid
import value


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, value.Thing]{ a: 1, b: value.Thing{ id: 6 } }
	}
	println('${g.p.a} ${g.p.b.id}')
}
