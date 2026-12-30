import mid
import value

struct Box[T] {
	q T
}

fn outer[T](b Box[T]) T {
	return mid.list(b)[0].q
}

fn use() int {
	return mid.G[int]{ b: value.Box[int]{} }.b.k
}

fn main() {
	println(outer(Box[int]{ q: 3 }))
	println(outer(Box[string]{ q: 'a' }))
	println(use())
}
