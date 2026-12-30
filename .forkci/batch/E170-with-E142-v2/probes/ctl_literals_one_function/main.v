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
	println(Plus{}.call(5))
	println(Times{}.call(5))
}
