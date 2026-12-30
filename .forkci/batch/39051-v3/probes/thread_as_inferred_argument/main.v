fn twice[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

fn keep[X](x X) X {
	return x
}

fn outer[T](x T) []T {
	t := keep(start[T](x))
	return t.wait()
}

fn strings() []string {
	return ['c']
}

fn start_strings() thread []string {
	return spawn strings()
}

fn main() {
	t := keep(start_strings())
	println(t.wait())
	println(outer('a'))
	println(outer(3))
}
