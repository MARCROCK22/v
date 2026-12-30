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

fn run(h Holder) {
	if h.all[0] != none {
		show(h.all[0])
		show(h.all[1])
	}
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
