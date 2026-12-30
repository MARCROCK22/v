struct Down {
mut:
	n int
}

fn (mut d Down) next() ?int {
	if d.n == 0 {
		return none
	}
	d.n--
	return d.n
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	down := Down{2}
	for v in down {
		println(kind(v))
	}
	println(x)
}

fn main() {
	run('s')
}
