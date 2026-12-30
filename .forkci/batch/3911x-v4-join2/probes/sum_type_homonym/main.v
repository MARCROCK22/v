import mid
import value
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: value.Box[int](value.A[int]{
			x: 3
		})
	}
	if g.b is value.A[int] {
		println('A ${g.b.x}')
	}
}
