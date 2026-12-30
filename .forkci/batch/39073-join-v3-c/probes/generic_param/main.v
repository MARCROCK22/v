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

fn pick[T](o ?T, other T) string {
	f := fn [T](o ?T, other T) string {
		if o == none {
			return 'none'
		}
		g := fn [T](o string, other T) string {
			return '${o.len} ${other}'
		}
		return g[T]('abc', other) + ' ${o}'
	}
	return f[T](o, other)
}

fn main() {
	println(pick[int](3, 4))
	println(pick[string](none, 'x'))
}
