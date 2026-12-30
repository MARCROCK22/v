module other

import mid

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{ a: 2 }.a
}

pub fn show() {
	g := mid.G[int]{
		b: mid.A[int]{
			x: 3
		}
	}
	println(g.b.x)
}
