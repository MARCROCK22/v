import other

struct Box[K] {
	q K
}

fn main() {
	println(other.f())
	println(Box[int]{ q: 1 }.q)
}
