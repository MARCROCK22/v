import mid

struct Box[T] {
	q T
}

fn main() {
	b, n := mid.two(Box[int]{ q: 3 })
	println(b.q + n)
}
