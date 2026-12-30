fn twice[T](x T) []T {
	return [x, x]
}

fn pick[T]() fn (T) []T {
	return twice[T]
}

fn start_pick[T]() thread fn (T) []T {
	return spawn pick[T]()
}

fn main() {
	t := start_pick[int]()
	f := t.wait()
	println(f(3))
}
