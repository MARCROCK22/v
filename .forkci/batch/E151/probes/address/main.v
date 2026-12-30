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

fn deref[T](x &T) string {
	return T.name
}

fn run(h Holder) {
	if h.o != none {
		println(deref(&h.o))
	}
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
