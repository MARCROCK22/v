fn twice[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

fn outer[T](x T) []T {
	t := start[T](x)
	return wait_for(t)
}

fn outer_inferred[T](x T) []T {
	return wait_for(start(x))
}

fn outer_param[T](t thread []T) []T {
	return wait_for[T](t)
}

fn main() {
	println(outer('a'))
	println(outer(3))
	println(outer_inferred('b'))
	println(outer_param(start(4)))
}
