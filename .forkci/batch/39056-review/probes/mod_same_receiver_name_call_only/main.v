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
	println(shapes.call_open(Box[u16]{1, 2}))
	println(shapes.call_open(shapes.Box[u16]{1}))
}
