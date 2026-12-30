fn twice[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

fn main() {
	println(wait_for[string](start('c')))
}
