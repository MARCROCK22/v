import maker
import value

struct Crate[T] {
	q T
}

fn take(b Crate[int]) int {
	return b.q
}

fn main() {
	println(maker.S[int]{}.b.z)
	println(take(Crate[int]{ q: 1 }))
	println(value.get().v)
}
