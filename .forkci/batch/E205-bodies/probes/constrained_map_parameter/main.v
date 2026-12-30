type Num = f64 | int

fn made[T Num](x T) map[string]T {
	return {
		'k': x
	}
}

fn taken[T Num](t thread map[string]T) map[string]T {
	return t.wait()
}

fn run[T Num](x T) map[string]T {
	return taken[T](spawn made[T](x))
}

fn main() {
	println(run(1))
	println(run(1.5))
}
