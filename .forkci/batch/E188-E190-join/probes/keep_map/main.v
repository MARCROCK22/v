import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	m := {
		1: other.make(3)
	}
	println(m[1].a)
}
