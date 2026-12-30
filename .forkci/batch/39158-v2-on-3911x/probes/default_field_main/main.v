import maker
import value

struct Box[T] {
	q T
}

fn take(b Box[int]) int {
	return b.q
}

fn main() {
	println(maker.S[int]{}.b.v)
	println(take(Box[int]{ q: 1 }))
	println(value.get().v)
}
