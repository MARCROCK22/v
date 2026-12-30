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
	println(shapes.passes(Shape{'x'}).text)
	println(shapes.passes(shapes.Shape{3}).n)
	println(shapes.passes([Shape{'y'}])[0].text)
	println(shapes.passes(5))
}
