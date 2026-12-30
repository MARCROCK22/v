fn first[T](t thread []T) T {
	return t.wait()[0]
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	t := spawn pair(x)
	println(first[T](t))
}

fn main() {
	run(1)
	run('s')
}
