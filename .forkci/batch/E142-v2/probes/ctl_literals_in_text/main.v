struct Plus {
	call fn (int) int = fn (n int) int {
		return n + 1
	}
}

struct Times {
	call fn (int) int = fn (n int) int {
		return n * 100
	}
}

fn main() {
	println(plus())
	println(times())
}

fn plus() int {
	value := Plus{}
	g := fn (n int) int {
		return n
	}
	return g(value.call(5))
}

fn times() int {
	value := Times{}
	g := fn (n int) int {
		return n
	}
	return g(value.call(5))
}
