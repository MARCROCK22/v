import other

struct Box[T] {
	q T
}

fn main() {
	println(other.f())
	println(Box[int]{ q: 1 }.q)
}
