type Id = int

fn list[T](x T) []T {
	return [x]
}

fn name[T](_ T) string {
	return T.name
}

fn main() {
	println(name(list(Id(1))))
	x := list(Id(1))
	println(name(x))
}
