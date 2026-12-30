fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(o ?int, p ?int) string {
	if o == none || p == none {
		return 'none'
	}
	return '${o + p}'
}

fn main() {
	lit := fn (o ?int, p ?int) string {
		if o == none || p == none {
			return 'none'
		}
		return '${o + p}'
	}
	println(named(1, 2))
	println(named(1, none))
	println(named(none, 2))
	println(lit(1, 2))
	println(lit(1, none))
	println(lit(none, 2))
}
