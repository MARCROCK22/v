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
	println(f64(run(Mark(1.25), Mark(2.5))))
}
