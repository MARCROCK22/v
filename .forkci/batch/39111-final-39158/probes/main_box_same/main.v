import mid

struct Box[T] {
	q T
}

fn outer[T](b Box[T]) T {
	return mid.same(b).q
}

fn main() {
	println(outer(Box[int]{ q: 3 }))
	println(outer(Box[string]{ q: 'a' }))
}
