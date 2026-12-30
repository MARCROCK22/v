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

struct Box[T] {
	size T
	list []T
}

fn run[T](b ?Box[T]) {
	if b != none {
		println(kind(b.size))
	}
}

fn main() {
	run(?Box[Id](Box[Id]{Id(5), []}))
}
