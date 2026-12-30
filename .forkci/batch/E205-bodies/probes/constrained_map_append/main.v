type Num = f64 | int

fn made[T Num](x T) map[string]T {
	return {
		'k': x
	}
}

fn run[T Num](x T) map[string]T {
	mut ts := []thread map[string]T{}
	ts << spawn made[T](x)
	ts << spawn made(x)
	all := ts.wait()
	return all[1]
}

fn main() {
	println(run(1))
	println(run(1.5))
}
