type Id = int

fn name[T](_ T) string {
	return T.name
}

fn list[T](x T) []T {
	return [x]
}

fn run[T](_ T) {
	l := list(Id(1))
	println(name(l))
}

fn main() {
	run(1)
	run(Id(1))
	run('s')
}
