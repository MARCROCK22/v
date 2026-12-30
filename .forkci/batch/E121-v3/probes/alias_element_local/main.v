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

fn run[T](o ?[]T) {
	if o != none {
		x := o[0]
		println(kind(x))
	}
}

fn main() {
	run(?[]Id([Id(5)]))
}
