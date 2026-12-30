import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	a := u8(1)
	for shapes in [Wrapped[u8]{a}] {
		println(shapes.value)
	}
	f := shapes.names[u8]
	r := f(a)
	println(r)
}
