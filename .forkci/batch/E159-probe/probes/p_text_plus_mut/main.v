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

fn put(mut a Mark, b Mark) {
	a += b
}

fn run(a Mark, b Mark) Mark {
	mut s := a
	put(mut s, b)
	return s
}

fn main() {
	println(string(run(Mark('ax'), Mark('bz'))))
}
