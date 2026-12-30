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

type Id = int

fn run(h []?Id) {
	x := h[0]
	if x != none {
		println(kind(x))
	}
}

fn main() {
	run([?Id(Id(4)), none])
}
