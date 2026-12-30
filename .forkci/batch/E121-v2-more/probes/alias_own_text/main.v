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

fn (i Id) str() string {
	return 'id ${int(i)}'
}

fn run[T](o ?[]T) {
	if o != none {
		println(show(o[0]))
	}
}

fn main() {
	run(?[]Id([Id(5)]))
}
