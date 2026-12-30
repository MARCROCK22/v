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
	if o != none {
		return '${o + 1}'
	}
	return 'x'
}

fn main() {
	lit := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		if o != none {
			return '${o + 1}'
		}
		return 'x'
	}
	println(named(3))
	println(named(none))
	println(lit(3))
	println(lit(none))
}
