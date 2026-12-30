import outer.inner

struct Crate[K] {
	q K
	l K
}

fn main() {
	println(inner.f())
	println(Crate[int]{ q: 1 }.q)
}
