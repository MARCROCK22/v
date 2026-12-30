fn first[U](t thread U) U {
	return t.wait()
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn run[T](x T) {
	t := spawn same(x)
	println(first[T](t))
}

fn main() {
	run(1)
	run('s')
}
