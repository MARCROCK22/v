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

fn run[T](x T) {
	once := Once[T]{
		value: x
	}
	for v in once {
		println(v)
	}
}

fn main() {
	run('s')
}
