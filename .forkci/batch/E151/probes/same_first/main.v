fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

struct Holder {
mut:
	o ?int
	all []?int
}

fn run(h Holder, p ?int) {
	if h.o != none {
		println(same(h.o, p))
	}
}

fn main() {
	run(Holder{
		o: 3
	}, 4)
}
