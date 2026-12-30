struct Box[T] {
	items []T
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	b := Box[T]{
		items: [x]
	}
	println(b.items.map(kind(it)))
}

fn main() {
	run('s')
}
