import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	mut b := other.make(3)
	b = other.make(4)
	println(b.a)
}
