fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(o ?int) string {
	if o == none || o < 3 {
		return 'none'
	}
	return '${o + 1}'
}

fn main() {
	lit := fn (o ?int) string {
		if o == none || o < 3 {
			return 'none'
		}
		return '${o + 1}'
	}
	println(named(3))
	println(named(2))
	println(named(none))
	println(lit(3))
	println(lit(2))
	println(lit(none))
}
