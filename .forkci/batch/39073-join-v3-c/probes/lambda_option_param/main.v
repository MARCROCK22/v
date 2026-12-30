fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Cat {
	n int
}

type Value = Cat | int

fn options() []?int {
	return [?int(none), 2]
}

fn main() {
	f := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		return '${options().map(|o| num(o))}'
	}
	println(f(3))
	println(f(none))
}
