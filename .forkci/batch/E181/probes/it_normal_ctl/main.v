fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	println([x].map(kind(it)))
}

fn main() {
	run('s')
}
