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

struct Holder {
mut:
	v Mark
}

fn run(a Mark, b Mark) Mark {
	mut h := Holder{a}
	h.v += b
	return h.v
}

fn main() {
	println(string(run(Mark('ax'), Mark('bz'))))
}
