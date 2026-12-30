fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	t := spawn pair(x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
