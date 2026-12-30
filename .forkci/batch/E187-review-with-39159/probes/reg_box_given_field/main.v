import shapes

struct Box[T] {
	q T
}

fn main() {
	println(shapes.Item{ size: 3 }.size)
	println('${Box[int]{ q: 1 }.q}')
}
