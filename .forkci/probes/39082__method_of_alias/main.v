type Id = int

fn name[T](_ T) string {
	return T.name
}

fn same[T](x T) T {
	return x
}

fn list[T](x T) []T {
	return [x]
}

fn (i Id) str() string {
	return 'id ${int(i)}'
}

fn show[T](x T) string {
	return '${x}'
}

fn main() {
	println(show(list(Id(1))))
	println(show(same(Id(1))))
	l := list(Id(1))
	println(show(l))
}
