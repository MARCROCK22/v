import mid
import value

struct Box[T] {
	q T
}

fn outer[T](b Box[T]) T {
	return (mid.opt(b) or { b }).q
}

fn use() int {
	return mid.G[int]{ b: value.Box[int]{} }.b.k
}

fn main() {
	println(outer(Box[int]{ q: 3 }))
	println(outer(Box[string]{ q: 'a' }))
	println(use())
}
