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
	println(name(list(Id(1))))
}
