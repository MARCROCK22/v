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

fn put(mut a Mark, b Mark) {
	a += b
}

fn run(a Mark, b Mark) Mark {
	mut s := a
	put(mut s, b)
	return s
}

fn main() {
	println(f64(run(Mark(1.25), Mark(2.5))))
}
