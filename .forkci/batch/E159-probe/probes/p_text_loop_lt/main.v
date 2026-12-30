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
	mut found := a
	for item in [b] {
		if item < found {
			found = item
			return true
		}
	}
	return false
}

fn main() {
	println(run(Mark('ax'), Mark('ay')))
	println(run(Mark('ax'), Mark('bz')))
}
