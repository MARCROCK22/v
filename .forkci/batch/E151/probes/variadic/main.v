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

fn last[T](items ...T) string {
	return '${T.name} ${items.len}'
}

fn run(h Holder) {
	if h.o != none {
		println(last(h.o))
		println(last(h.o, 4))
	}
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
