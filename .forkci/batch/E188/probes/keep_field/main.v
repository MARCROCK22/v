import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	println(other.hold(3).b.a)
}
