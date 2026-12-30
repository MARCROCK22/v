fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn named(all []?int) string {
	mut s := ''
	for x in all {
		if x == none {
			continue
		}
		s += '${x + 1}'
	}
	return s
}

fn main() {
	lit := fn (all []?int) string {
		mut s := ''
		for x in all {
			if x == none {
				continue
			}
			s += '${x + 1}'
		}
		return s
	}
	println(named([?int(1), none, 2]))
	println(lit([?int(1), none, 2]))
}
