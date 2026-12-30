import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	for b in other.hold(3).list {
		println(b.a)
	}
}
