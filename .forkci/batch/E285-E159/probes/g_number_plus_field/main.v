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

struct Holder[T] {
mut:
	v T
}

fn run[T](a T, b T) T {
	mut h := Holder[T]{a}
	h.v += b
	return h.v
}

fn main() {
	println(f64(run(Mark(1.25), Mark(2.5))))
}
