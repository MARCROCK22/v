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

fn run(o ?int, p ?int) {
	if o != none {
		println(same(o, p))
	}
}

fn main() {
	run(3, 4)
}
