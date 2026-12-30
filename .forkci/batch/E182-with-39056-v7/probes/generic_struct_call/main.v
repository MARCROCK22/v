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

fn run(x Any, a int) {
	if x is Holder[string] {
		println(x.names[int](a))
	}
}

fn main() {
	run(Holder[string]{
		item: 'q'
	}, 5)
}
