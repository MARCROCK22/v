fn join[T](t thread T) T {
	return t.wait()
}

fn join_list[T](t thread []T) []T {
	return t.wait()
}

fn join_all[T](ts []thread T) []T {
	return ts.wait()
}

fn join_lists[T](ts []thread []T) [][]T {
	return ts.wait()
}

fn first[T](t thread []T) T {
	return t.wait()[0]
}

fn same[T](x T) T {
	return x
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	t := [spawn pair(x), spawn pair(x)]
	r := join_lists[T](t)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
