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
	f := fn (v Value) int {
		if v !is Cat {
			return -5
		}
		return if v.type_name() == Value(Cat{1}).type_name() { 1 } else { 0 }
	}
	println(f(Value(Cat{3})))
}
