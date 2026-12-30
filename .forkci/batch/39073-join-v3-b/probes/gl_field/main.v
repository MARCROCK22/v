fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

struct Holder {
	o ?int
}

fn named(h Holder) string {
	if h.o == none {
		return 'none'
	}
	return '${h.o + 1}'
}

fn main() {
	lit := fn (h Holder) string {
		if h.o == none {
			return 'none'
		}
		return '${h.o + 1}'
	}
	println(named(Holder{
				o: 3
			}))
	println(named(Holder{}))
	println(lit(Holder{
				o: 3
			}))
	println(lit(Holder{}))
}
