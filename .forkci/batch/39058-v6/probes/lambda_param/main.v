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

fn main() {
	f := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		texts := ['a', 'bcd'].map(|o| o.len)
		sum := [1, 2].map(|n| n + o)
		return '${texts} ${sum}'
	}
	println(f(3))
	println(f(none))
}
