@[params]
struct Config[T] {
	list []T
	size int
}

fn with[T](x T, c Config[T]) string {
	return '${T.name} ${c.list.len}'
}

fn run[T](o ?T) {
	if o != none {
		println(with(o, size: 1))
	}
}

fn main() {
	run(?int(3))
}
