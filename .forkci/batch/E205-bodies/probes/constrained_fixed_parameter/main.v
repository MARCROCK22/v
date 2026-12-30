type Num = f64 | int

fn made[T Num](x T) [2]T {
	return [x, x]!
}

fn taken[T Num](t thread [2]T) [2]T {
	return t.wait()
}

fn run[T Num](x T) [2]T {
	return taken[T](spawn made[T](x))
}

fn main() {
	println(run(1))
	println(run(1.5))
}
