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

fn biggest[T](a T, b T) T {
	return if a > b { a } else { b }
}

fn run(h Holder) {
	if h.o != none {
		println(biggest(h.o, 2))
		println(biggest(2, h.o))
	}
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
