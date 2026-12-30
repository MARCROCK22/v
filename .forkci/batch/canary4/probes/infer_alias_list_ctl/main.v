struct Id {
	n int
}

fn list[T](x T) []T {
	return [x]
}

fn plain() []Id {
	return [Id{1}]
}

fn name[T](_ T) string {
	return T.name
}

fn main() {
	println(name(list(Id{1})))
	println(name(plain()))
}
