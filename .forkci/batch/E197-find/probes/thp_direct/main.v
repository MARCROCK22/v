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
	println(first(spawn same(x)))
}

fn main() {
	run(1)
	run('s')
}
