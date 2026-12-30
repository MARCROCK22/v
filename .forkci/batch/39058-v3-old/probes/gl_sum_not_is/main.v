fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

type Value = Cat | int | string

struct Cat {
	n int
}

fn named(v Value) string {
	if v !is Cat {
		return 'no'
	}
	return '${v.n}'
}

fn main() {
	lit := fn (v Value) string {
		if v !is Cat {
			return 'no'
		}
		return '${v.n}'
	}
	println(named(Cat{
				n: 5
			}))
	println(named(Value(3)))
	println(lit(Cat{
				n: 5
			}))
	println(lit(Value(3)))
}
