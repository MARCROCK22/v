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
	println(name(same(Id(1))))
	println(name(same(same(Id(1)))))
	println(name(list(same(Id(1)))))
	println(name(list(list(Id(1)))))
}
