fn first[T](t thread []T) T {
	return t.wait()[0]
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	t := spawn pair(x)
	println(first(t))
	println(first(spawn pair(x)))
	u := spawn pair(x)
	println(first[T](u))
}

fn main() {
	run(1)
	run('s')
}
