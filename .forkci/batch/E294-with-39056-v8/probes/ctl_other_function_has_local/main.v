struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn local() {
	shapes := Wrapped[u8]{1}
	println(shapes.value)
}

fn main() {
	local()
	println(from_module())
}
