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

fn run(x string) {
	once := Once[string]{
		value: x
	}
	for v in once {
		println(kind(v))
	}
}

fn main() {
	run('s')
}
