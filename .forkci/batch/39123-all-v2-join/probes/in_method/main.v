struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

struct Outer[T] {
	inner Holder[T]
}

fn (o Outer[T]) run(x T) {
	f := o.inner.names[T]
	println(f(x))
	g := o.inner.names[[]int]
	println(g([1]))
}

fn main() {
	Outer[int]{Holder[int]{1}}.run(2)
	Outer[string]{Holder[string]{'a'}}.run('b')
}
