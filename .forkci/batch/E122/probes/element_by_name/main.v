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

fn run(h Holder, i int) {
	if h.all[i] != none {
		show(h.all[i])
	}
}

fn main() {
	run(Holder{
		all: [?int(1), none]
	}, 0)
}
