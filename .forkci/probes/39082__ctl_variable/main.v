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

fn main() {
	l := list(Id(1))
	println(name(l))
	println(name(Id(1)))
	println(name([Id(1)]))
}
