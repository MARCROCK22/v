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

fn bump[T](mut x T) string {
	x = x + 1
	return T.name
}

fn run(mut h Holder) {
	if h.o != none {
		println(bump(mut h.o))
		println(h.o)
	}
}

fn main() {
	mut h := Holder{
		o: 3
	}
	run(mut h)
}
