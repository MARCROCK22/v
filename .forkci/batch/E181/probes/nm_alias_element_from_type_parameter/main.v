type Id = int

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([x].map(kind(it)))
}

fn main() {
	run(Id(4))
}
