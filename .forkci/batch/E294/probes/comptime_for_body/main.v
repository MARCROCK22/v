struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

struct Row {
	n int
	s string
}

fn run[A](a A) {
	$for field in A.fields {
		shapes := Wrapped[string]{field.name}
		println(shapes.names[int](1))
	}
}

fn main() {
	run(Row{1, 's'})
	println(other())
}
