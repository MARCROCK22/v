fn first[T](t thread T) T {
	return t.wait()
}

fn same[T](x T) T {
	return x
}

fn run[T](x T) {
	t := spawn same(x)
	println(first(t))
}

fn main() {
	run(1)
	run('s')
}
