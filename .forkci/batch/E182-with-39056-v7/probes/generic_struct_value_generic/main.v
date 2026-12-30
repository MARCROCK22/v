struct Holder[T] {
	item T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${h.item} ${T.name} ${U.name}'
}

fn (h Holder[T]) only[U]() string {
	return '${T.name} ${U.name}'
}

type Any = Holder[string] | int

fn run[A](x Any, a A) {
	if x is Holder[string] {
		f := x.names[A]
		println(f(a))
	}
}

fn main() {
	run(Holder[string]{
		item: 'q'
	}, 5)
	run(Holder[string]{
		item: 'q'
	}, 's')
}
