struct Once[T] {
	value T
mut:
	done bool
}

fn (mut o Once[T]) next() ?T {
	if o.done {
		return none
	}
	o.done = true
	return o.value
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	for v in Once[T]{value: x} {
		for w in Once[[]T]{value: [v]} {
			println(kind(w))
		}
		println(kind(v))
	}
}

fn main() {
	run('s')
}
