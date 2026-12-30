fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

struct Holder {
	o ?int
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		mut l := []?int{}
		l << o
		h := Holder{
			o: o
		}
		mut z := ?int(none)
		z = o
		return num(l[0]) + num(h.o) + num(z) + num(o)
	}
	println(f(3))
	println(f(none))
}
