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

fn run(a Mark, b Mark) bool {
	mut l := [a, b]
	l.sort(a < b)
	return l[0] == a && a != b
}

fn main() {
	println(run(Mark(1.25), Mark(1.75)))
	println(run(Mark(1.25), Mark(2.5)))
}
