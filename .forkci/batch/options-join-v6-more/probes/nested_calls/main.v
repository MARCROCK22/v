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

fn id[T](x T) T {
	return x
}

fn run(h Holder) {
	if h.o != none {
		println(show(id(h.o)))
		println(id(h.o) + 1)
		println(show(id(id(h.o))))
	}
}

fn main() {
	run(Holder{
		o: 3
	})
}
