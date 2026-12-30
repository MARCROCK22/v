fn made[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn made[T](x)
}

fn run[T](x T) []T {
	t := start[T](x)
	return t.wait()
}

fn main() {
	println(run(1))
	println(run(1.5))
}
