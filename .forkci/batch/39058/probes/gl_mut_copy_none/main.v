fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(o ?int) string {
	mut x := o
	if x == none {
		return 'none'
	}
	x = none
	return '${num(x)}'
}

fn main() {
	lit := fn (o ?int) string {
		mut x := o
		if x == none {
			return 'none'
		}
		x = none
		return '${num(x)}'
	}
	println(named(3))
	println(named(none))
	println(lit(3))
	println(lit(none))
}
