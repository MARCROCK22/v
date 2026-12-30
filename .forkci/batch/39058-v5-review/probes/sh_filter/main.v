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
		if o == none {
			return -5
		}
		l := ['a', 'bcd'].filter(fn (o string) bool {
			return o.len > 1
		})
		return num(o) + l.len
	}
	println(f(3))
	println(f(none))
}
