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
	println(f(3))
	println(f(none))
}

fn f(o ?int) int {
	mut n := 0
	for {
		if o == none {
			break
		}
		n = num(o)
		break
	}
	return n + (o or { 7 })
}
