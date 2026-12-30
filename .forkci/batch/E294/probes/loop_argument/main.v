import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn call_with(f fn (u8) string) string {
	return f(9)
}

fn main() {
	for shapes in [Wrapped[u8]{1}] {
		println(call_with(shapes.names[u8]))
	}
	println(call_with(shapes.names[u8]))
}
