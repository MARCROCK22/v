struct P {
	n int
}

fn (p P) str() string {
	return 'P${p.n}'
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn same[U](x U) U {
	return x
}

fn run[T](x T) {
	println([x].map(kind(it)))
	ps := [P{2}, P{1}]
	println(ps.sorted(same(a.n) < same(b.n)))
}

fn main() {
	run(P{3})
}
