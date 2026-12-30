fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn set[T](mut o ?T, v T) {
	o = v
}

fn run[T](mut o ?T, v T) {
	if o != none {
		set(mut o, v)
	}
}

fn main() {
	mut p := maybe(3)
	run(mut p, 9)
	println(num(p))
}
