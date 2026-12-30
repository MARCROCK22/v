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
	mut p := maybe(3)
	println(num(f(mut p, false)))
	println(num(f(mut p, true)))
}

fn f(mut o ?int, c bool) ?int {
	if o == none || c {
		return none
	}
	return o? + 1
}
