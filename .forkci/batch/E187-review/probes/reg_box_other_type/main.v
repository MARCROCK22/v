import shapes

struct Box[T] {
	q T
}

fn main() {
	println(shapes.name())
	println('${Box[u8]{ q: 1 }.q}')
}
