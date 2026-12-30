type Mark = f64

fn (a Mark) == (b Mark) bool {
	return int(a) == int(b)
}

fn (a Mark) < (b Mark) bool {
	return int(a) > int(b)
}

fn (a Mark) + (b Mark) Mark {
	return Mark(f64(a) + f64(b) + 100)
}

fn run[T](a T, b T) bool {
	x := a
	y := [b]
	return x == y[0]
}

fn main() {
	println(run(Mark(1.25), Mark(1.75)))
	println(run(Mark(1.25), Mark(2.5)))
}
