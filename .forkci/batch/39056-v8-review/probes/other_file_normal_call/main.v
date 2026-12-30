struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	a := u8(1)
	shapes := Wrapped[u8]{a}
	r := shapes.names[u8](a)
	println(r)
	println(other())
}
