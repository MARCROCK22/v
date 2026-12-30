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
	println(h.o != none && show(h.o) == 'int: 3')
	println(h.o == none || show(h.o) == 'int: 3')
}

fn main() {
	run(Holder{
		o: 3
	})
	run(Holder{})
}
