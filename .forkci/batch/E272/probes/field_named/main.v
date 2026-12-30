fn num(o ?int) int {
	return o or { -1 }
}

struct Holder {
	o ?int
}

fn f(h Holder) {
	if h.o != none {
		y := ?int(h.o)
		println(num(y))
	}
}

fn main() {
	f(Holder{ o: 3 })
}
