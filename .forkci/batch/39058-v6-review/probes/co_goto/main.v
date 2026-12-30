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
	f := fn (o ?int) int {
		mut n := 0
		if o == none {
			unsafe {
				goto done
			}
		}
		n = num(o)
		done:
		return n
	}
	println(f(3))
	println(f(none))
}
