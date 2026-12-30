module other

import mid
import mid2

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{ a: 2 }.a
}

pub fn show() {
	g := mid2.G[int]{
		b: mid.A[int]{
			x: 3
		}
	}
	println(g.b.x)
}
