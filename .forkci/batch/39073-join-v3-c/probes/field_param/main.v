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

struct Box {
	v Value
}

struct Other {
	v string
}

fn main() {
	f := fn (b Box) int {
		if b.v !is Cat {
			return -5
		}
		g := fn (b Other) int {
			return b.v.len
		}
		return b.v.n + g(Other{ v: 'abc' })
	}
	println(f(Box{ v: Cat{ n: 1 } }))
	println(f(Box{ v: 4 }))
}
