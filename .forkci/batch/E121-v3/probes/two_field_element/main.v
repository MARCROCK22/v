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

struct Box[T] {
	size T
	list []T
}

fn run[T](b ?Box[T], l []?T) {
	if b != none {
		println(count(b.list[0], l))
	}
}

fn main() {
	run(?Box[int](Box[int]{5, [7]}), [?int(1), none])
}
