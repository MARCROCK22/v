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
	x := h.all[0]
	if x != none {
		println(count(x, h.all))
	}
}

fn main() {
	run(Holder{
		o:   3
		all: [?int(1), none]
	})
}
