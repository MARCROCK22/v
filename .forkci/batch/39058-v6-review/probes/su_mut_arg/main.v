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
	f := fn (mut v Value) int {
		if v !is Cat {
			return -5
		}
		grow(mut v)
		return match v {
			Cat { v.n }
			else { -1 }
		}
	}
	mut v := Value(Cat{3})
	println(f(mut v))
}
