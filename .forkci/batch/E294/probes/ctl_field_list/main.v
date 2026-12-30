struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

struct Table {
	names []string
}

fn main() {
	shapes := Table{['a', 'b']}
	i := 1
	println(shapes.names[i])
	println(other())
}
