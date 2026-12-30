@[params]
struct Config[T] {
	list []T
	size int
}

fn with[T](x T, c Config[T]) string {
	return '${T.name} ${c.list.len}'
}

fn run[T](o ?T, l []?T) {
	c := Config[?T]{
		list: l
	}
	if o != none {
		println(with(o, c))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
