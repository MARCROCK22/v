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

fn main() {
	t := spawn pair(1)
	r := first(t)
	println(r)
	u := spawn pair('s')
	s := first(u)
	println(s)
}
