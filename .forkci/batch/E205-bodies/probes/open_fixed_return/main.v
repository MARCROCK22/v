fn made[T](x T) [2]T {
	return [x, x]!
}

fn start[T](x T) thread [2]T {
	return spawn made[T](x)
}

fn run[T](x T) [2]T {
	t := start[T](x)
	return t.wait()
}

fn main() {
	println(run(1))
	println(run(1.5))
}
