import mid

struct Thing {
	q int
}

struct Hold[T] {
	p mid.Pair[T, Thing]
}

fn main() {
	h := Hold[int]{ p: mid.Pair[int, Thing]{ a: 1, b: Thing{ q: 4 } } }
	println(h.p.b.q)
}
