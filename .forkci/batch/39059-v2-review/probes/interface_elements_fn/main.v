interface Source[T] {
	get() T
}

struct One {
	n int
}

fn (o One) get() int {
	return o.n
}

fn total[T](list ...Source[T]) string {
	mut text := '${T.name}'
	for x in list {
		text += ' ${x.get()}'
	}
	return text
}

fn main() {
	sources := [Source[int](One{1}), Source[int](One{2})]
	println(total(sources[0], sources[1]))
}
