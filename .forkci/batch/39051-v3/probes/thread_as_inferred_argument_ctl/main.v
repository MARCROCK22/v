fn same[T](x T) T {
	return x
}

fn start[T](x T) thread T {
	return spawn same[T](x)
}

fn keep[X](x X) X {
	return x
}

fn outer[T](x T) T {
	t := keep(start[T](x))
	return t.wait()
}

fn main() {
	println(outer('a'))
	println(outer(3))
}
