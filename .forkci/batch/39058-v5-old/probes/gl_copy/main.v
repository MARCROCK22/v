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
	y := o
	return '${y * 2}'
}

fn main() {
	lit := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		y := o
		return '${y * 2}'
	}
	println(named(3))
	println(named(none))
	println(lit(3))
	println(lit(none))
}
