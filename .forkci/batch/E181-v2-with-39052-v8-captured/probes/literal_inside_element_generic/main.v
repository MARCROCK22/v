fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	r := [[x]].map(kind(it[0]) + it.map(fn (v T) string {
		return kind(v)
	})[0] + kind(it[0]))
	println(r)
}

fn main() {
	run('s')
	run(2.5)
}
