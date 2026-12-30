import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	for shapes in [Wrapped[u8]{1}] {
		run := fn [shapes] () {
			println(shapes.names[u8](2))
		}
		run()
	}
	println(shapes.names[u8](3))
	g := shapes.names[u8]
	println(g(4))
}
