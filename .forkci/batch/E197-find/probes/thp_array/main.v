fn first[U](t thread []U) U {
	return t.wait()[0]
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn run[T](x T) {
	t := spawn pair(x)
	println(first(t))
}

fn main() {
	run(1)
	run('s')
}
