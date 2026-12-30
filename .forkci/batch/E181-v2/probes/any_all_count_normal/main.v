fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	println([x].any(kind(it) == 'string s'))
	println([x].all(kind(it) == 'string s'))
	println([x].count(kind(it) == 'string s'))
}

fn main() {
	run('s')
}
