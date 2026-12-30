import outer.inner

struct Box[K] {
	q K
	l K
}

fn main() {
	println(inner.f())
	println(Box[int]{ q: 1 }.q)
}
