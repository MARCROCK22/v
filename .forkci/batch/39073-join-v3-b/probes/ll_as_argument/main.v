fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn apply(f fn (o ?int) int, o ?int) int {
	return f(o)
}

fn main() {
	println(apply(fn (o ?int) int {
				if o == none {
					return -5
				}
				return o + 1
			}, 3))
	println(apply(fn (o ?int) int {
				if o == none {
					return -5
				}
				return o + 1
			}, none))
	all := [?int(1), none]
	println(all.map(fn (o ?int) int {
				if o == none {
					return -5
				}
				return next(o)
			}))
}
