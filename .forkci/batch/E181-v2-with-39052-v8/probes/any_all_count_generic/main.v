fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([x].any(kind(it) == 'string s'))
	println([x].all(kind(it) == 'string s'))
	println([x].count(kind(it) == 'string s'))
}

fn main() {
	run('s')
}
