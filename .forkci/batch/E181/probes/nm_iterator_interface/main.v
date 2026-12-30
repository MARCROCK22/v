interface Source {
mut:
	next() ?int
}

struct Two {
mut:
	n int = 2
}

fn (mut t Two) next() ?int {
	if t.n == 0 {
		return none
	}
	t.n--
	return t.n
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	mut src := Source(Two{})
	for v in src {
		println(kind(v))
	}
	println(x)
}

fn main() {
	run('s')
}
