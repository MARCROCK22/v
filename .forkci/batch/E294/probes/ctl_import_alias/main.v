import shapes as s

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	println(s.names[u8](1))
	for s in [Wrapped[u8]{2}] {
		println(s.names[u8](3))
	}
	println(s.names[u8](4))
}
