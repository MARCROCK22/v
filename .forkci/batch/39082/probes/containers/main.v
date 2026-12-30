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

fn by_name[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn maybe[T](x T) ?T {
	return x
}

fn fixed[T](x T) [2]T {
	return [x, x]!
}

fn main() {
	println(name(by_name(Id(1))))
	println(name(maybe(Id(1)) or { Id(2) }))
	println(name(fixed(Id(1))))
}
