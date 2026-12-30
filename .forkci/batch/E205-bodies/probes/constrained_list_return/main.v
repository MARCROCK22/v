type Num = f64 | int

fn made[T Num](x T) []T {
	return [x, x]
}

fn start[T Num](x T) thread []T {
	return spawn made[T](x)
}

fn run[T Num](x T) []T {
	t := start[T](x)
	return t.wait()
}

fn main() {
	println(run(1))
	println(run(1.5))
}
