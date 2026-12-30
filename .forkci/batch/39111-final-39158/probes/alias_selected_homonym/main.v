import mid
import value
import labels

fn main() {
	g := mid.G[int]{
		b: value.A[int]{ x: 3 }
	}
	x := 'A ${g.b.x}'
	println(x)
	println(labels.one())
}
