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

fn run[A](a A) {
	f := shapes.names[A]
	println(f(a))
	g := names[A]
	println(g(a))
	b := shapes.Box[A]{a}
	h := b.names[A]
	println(h(a))
	c := Box[A]{a, 1}
	k := c.names[A]
	println(k(a))
	println(shapes.on_box(a))
}

fn main() {
	run(u8(1))
	run(u16(1))
}
