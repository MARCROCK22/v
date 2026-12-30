fn made[T](x T) [2]T {
	return [x, x]!
}

fn taken[T](t thread [2]T) [2]T {
	return t.wait()
}

fn run[T](x T) [2]T {
	return taken[T](spawn made[T](x))
}

fn main() {
	println(run(1))
	println(run(1.5))
}
