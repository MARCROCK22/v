import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	mut list := [Wrapped[u8]{1}]
	for mut shapes in list {
		f := shapes.names[u8]
		println(f(2))
	}
	println(shapes.names[u8](3))
	g := shapes.names[u8]
	println(g(4))
}
