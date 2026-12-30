struct Plus {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Times {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n * 100
		}
		return f()
	}
}

fn main() {
	println(plus())
	println(times())
}

fn plus() int {
	value := Plus{}
	return value.call(5)
}

fn times() int {
	value := Times{}
	return value.call(5)
}
