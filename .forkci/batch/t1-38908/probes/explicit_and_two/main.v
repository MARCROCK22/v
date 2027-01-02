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

fn pair[A, B](_ A, _ B) string {
	return '${A.name}/${B.name}'
}

fn main() {
	println(pair(list(Id(1)), same(1)))
	println(pair(same(1), list[Id](1)))
	println(name[[]Id](list(Id(1))))
}
