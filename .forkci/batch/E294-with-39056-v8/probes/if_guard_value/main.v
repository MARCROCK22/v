struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn find() ?Wrapped[u8] {
	return Wrapped[u8]{8}
}

fn main() {
	if shapes := find() {
		f := shapes.names[u8]
		println(f(2))
	}
	println(other())
}
