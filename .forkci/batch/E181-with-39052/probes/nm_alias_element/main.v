type Id = int

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	ids := [Id(4)]
	println(ids.map(kind(it)))
	println(x)
}

fn main() {
	run('s')
}
