import mid
import value

fn main() {
	g := mid.G[int]{
		b: value.Box[int](value.A[int]{
			x: 3
		})
	}
	if g.b is value.A[int] {
		println('A ${g.b.x}')
	}
}
