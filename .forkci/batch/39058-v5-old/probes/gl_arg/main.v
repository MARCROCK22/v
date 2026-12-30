fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(o ?int) string {
	if o == none {
		return 'none'
	}
	return '${next(o)}'
}

fn main() {
	lit := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		return '${next(o)}'
	}
	println(named(3))
	println(named(none))
	println(lit(3))
	println(lit(none))
}
