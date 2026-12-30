type Num = f64 | int

fn made[T Num](x T) [2]T {
	return [x, x]!
}

fn run[T Num](x T) [2]T {
	mut ts := []thread [2]T{}
	ts << spawn made[T](x)
	ts << spawn made(x)
	all := ts.wait()
	return all[1]
}

fn main() {
	println(run(1))
	println(run(1.5))
}
