import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	for shapes in [[Wrapped[u8]{1}]] {
		println(shapes.len)
		for inner in shapes {
			println(inner.value)
		}
	}
	for shapes in [Wrapped[u8]{5}] {
		f := shapes.names[u8]
		println(f(2))
	}
	println(shapes.names[u8](3))
	g := shapes.names[u8]
	println(g(4))
}
