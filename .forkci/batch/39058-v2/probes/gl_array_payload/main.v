fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(o ?[]int) string {
	if o == none {
		return 'none'
	}
	mut n := 0
	for v in o {
		n += v
	}
	return '${o.len} ${o[0]} ${n}'
}

fn main() {
	lit := fn (o ?[]int) string {
		if o == none {
			return 'none'
		}
		mut n := 0
		for v in o {
			n += v
		}
		return '${o.len} ${o[0]} ${n}'
	}
	println(named([1, 2]))
	println(named(none))
	println(lit([1, 2]))
	println(lit(none))
}
