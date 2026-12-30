fn made[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn start[T](x T) thread map[string]T {
	return spawn made[T](x)
}

fn run[T](x T) map[string]T {
	t := start[T](x)
	return t.wait()
}

fn main() {
	println(run(1))
	println(run(1.5))
}
