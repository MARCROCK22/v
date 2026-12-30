type Mark = string

fn (a Mark) == (b Mark) bool {
	return string(a)[0] == string(b)[0]
}

fn (a Mark) < (b Mark) bool {
	return string(a)[0] > string(b)[0]
}

fn (a Mark) + (b Mark) Mark {
	return Mark(string(a) + '-' + string(b))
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
	println(string(run(Mark('ax'), Mark('bz'))))
}
