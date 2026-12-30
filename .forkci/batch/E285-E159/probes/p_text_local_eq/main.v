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

fn run(a Mark, b Mark) bool {
	x := a
	y := [b]
	return x == y[0]
}

fn main() {
	println(run(Mark('ax'), Mark('ay')))
	println(run(Mark('ax'), Mark('bz')))
}
