fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	r := [[x, x]].map(it.map(kind(it)).len + it.len)
	println(r)
}

fn main() {
	run('s')
}
