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
	f := fn (v Value) int {
		if v !is Cat {
			return -5
		}
		g := fn (v int) int {
			return v * 2
		}
		return v.n + g(10)
	}
	println(f(Cat{ n: 1 }))
	println(f(4))
}
