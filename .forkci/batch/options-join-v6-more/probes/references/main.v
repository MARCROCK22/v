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

struct Item {
	n int
}

fn run[T](o ?[]&T) {
	if o != none {
		println(kind(o[0]))
	}
}

fn main() {
	run(?[]&Item([&Item{5}]))
}
