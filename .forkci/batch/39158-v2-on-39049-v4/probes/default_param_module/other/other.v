module other

import maker

struct Box[T] {
	q T
}

fn take(b Box[int]) int {
	return b.q
}

pub fn show() {
	println(maker.S[int]{}.b.z)
	println(take(Box[int]{ q: 1 }))
}
