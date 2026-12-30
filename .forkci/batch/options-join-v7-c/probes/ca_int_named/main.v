fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn main() {
	mut p := ?int(3)
	println(f(mut p))
	p = none
	println(f(mut p))
}

fn f(mut a ?int) int {
	h := fn [a] () int {
		return num(a)
	}
	return h()
}
