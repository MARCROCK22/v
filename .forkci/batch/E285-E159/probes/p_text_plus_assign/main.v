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

fn run(a Mark, b Mark) Mark {
	mut s := a
	s += b
	return s
}

fn main() {
	println(string(run(Mark('ax'), Mark('bz'))))
}
