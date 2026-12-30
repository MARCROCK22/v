import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	for i, shapes in [Wrapped[u8]{1}, Wrapped[u8]{2}] {
		println(i)
		f := shapes.names[u8]
		println(f(2))
	}
	println(shapes.names[u8](3))
	g := shapes.names[u8]
	println(g(4))
}
