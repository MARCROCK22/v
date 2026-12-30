import shapes

struct Box[T] {
	q T
}

fn main() {
	println(shapes.name())
	println(Box{ q: 1 }.q)
}
