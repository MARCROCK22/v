fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	more := [spawn pair(x), spawn pair(x)]
	println(more.wait())
}

fn main() {
	run(1)
	run('s')
}
