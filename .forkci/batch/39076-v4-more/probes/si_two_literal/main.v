@[params]
struct Config[T] {
	first T
	list  []T
}

fn with[T](x T, c Config[T]) string {
	return '${T.name} ${c.list.len}'
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(with(o, Config{ first: 3, list: l }))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
