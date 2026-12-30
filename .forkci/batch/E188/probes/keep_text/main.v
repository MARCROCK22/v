import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	println('${other.make(3)}'.contains('a: 3'))
}
