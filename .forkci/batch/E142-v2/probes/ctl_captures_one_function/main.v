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
	println(Plus{}.call(5))
	println(Times{}.call(5))
}
