import shapes

struct Shape {
	text string
}

struct Box[T] {
	value T
	more  int
}

fn (b Box[T]) names[U](_ U) string {
	return 'main box ${sizeof(T)} ${sizeof(U)}'
}

fn names[U](_ U) string {
	return 'main fn ${sizeof(U)}'
}

fn main() {
	println(shapes.on_open(Box[u8]{1, 2}))
	println(shapes.on_open(shapes.Box[u8]{1}))
	println(shapes.call_open(Box[u16]{1, 2}))
	println(shapes.call_open(shapes.Box[u16]{1}))
}
