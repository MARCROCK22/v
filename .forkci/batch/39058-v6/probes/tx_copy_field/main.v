fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Box {
mut:
	o ?int
}

fn main() {
	f := fn (h Box) string {
		if h.o == none {
			return 'none'
		}
		x := h.o
		return '${x} ${typeof(x).name}'
	}
	println(f(Box{ o: 3 }))
	println(f(Box{}))
}
