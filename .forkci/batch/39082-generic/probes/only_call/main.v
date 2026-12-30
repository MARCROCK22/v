type Id = int

fn name[T](_ T) string {
	return T.name
}

fn list[T](x T) []T {
	return [x]
}

fn run[T](_ T) {
	println(name(list(Id(1))))
}

fn main() {
	run(1)
	run(Id(1))
	run('s')
}
