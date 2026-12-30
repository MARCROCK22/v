import mid

struct Box[T] {
	q T
}

fn main() {
	println(mid.call(Box[int]{ q: 3 }, fn (b Box[int]) int {
		return b.q
	}))
}
