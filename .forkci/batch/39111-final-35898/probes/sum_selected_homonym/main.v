import mid
import value
import labels

fn main() {
	g := mid.G[int]{
		b: value.Box[int](value.A[int]{ x: 3 })
	}
	x := if g.b is value.A[int] { 'A ${g.b.x}' } else { 'no' }
	println(x)
	println(labels.one())
}
