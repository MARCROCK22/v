module other

import maker

struct Crate[T] {
	q T
}

fn take(b Crate[int]) int {
	return b.q
}

pub fn show() {
	println(maker.S[int]{}.n)
	println(take(Crate[int]{ q: 1 }))
}
