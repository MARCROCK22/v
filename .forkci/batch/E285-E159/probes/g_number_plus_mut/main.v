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

fn put[T](mut a T, b T) {
	a += b
}

fn run[T](a T, b T) T {
	mut s := a
	put[T](mut s, b)
	return s
}

fn main() {
	println(f64(run(Mark(1.25), Mark(2.5))))
}
