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
	mut l := [a, b]
	l.sort(a < b)
	return l[0] == a && a != b
}

fn main() {
	println(run(Mark('ax'), Mark('ay')))
	println(run(Mark('ax'), Mark('bz')))
}
