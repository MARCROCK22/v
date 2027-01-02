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

fn run[T](x T) {
	println(name(list(x)))
	l := list(x)
	println(name(l))
	println(name(list(Id(1))))
}

fn main() {
	run(Id(1))
	run(1)
	run('s')
}
