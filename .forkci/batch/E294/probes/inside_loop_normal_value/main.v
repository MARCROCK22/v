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
		f := shapes.names[u8]
		r := f(a)
		println(r)
	}
	println(shapes.sample.n)
}
