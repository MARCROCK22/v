fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

struct Holder {
mut:
	o   ?int
	all []?int
}

fn run(h Holder) {
	if h.o != none {
		println(show(h.o))
	}
	println(kind(h.o))
	if h.o == none {
		println(kind(h.o))
	} else {
		println(kind(h.o))
	}
}

fn main() {
	run(Holder{
		o: 3
	})
	run(Holder{})
}
