struct Cat {
	n int
}

type Value = Cat | int

fn (v Value) size() int {
	return match v {
		Cat { v.n }
		int { v * 100 }
	}
}

fn describe(v Value) string {
	return match v {
		Cat { 'cat' }
		int { 'int' }
	}
}

fn grow(mut v Value) {
	v = Value(Cat{9})
}

fn main() {
	f := fn (v Value, c bool) string {
		if v !is Cat {
			return '-'
		}
		w := if c { v } else { Value(3) }
		return describe(w)
	}
	println(f(Value(Cat{3}), true))
	println(f(Value(Cat{3}), false))
}
