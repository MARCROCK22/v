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
	f := fn (mut o ?int) int {
		mut n := 0
		for o != none && n < 50 {
			x := o or { 0 }
			n += x
			o = maybe(x - 1)
		}
		return n
	}
	mut p := maybe(3)
	println(f(mut p))
	println(num(p))
}
