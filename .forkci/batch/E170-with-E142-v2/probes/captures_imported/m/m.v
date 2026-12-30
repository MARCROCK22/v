module m

pub struct Plus {
pub:
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

pub struct Times {
pub:
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n * 100
		}
		return f()
	}
}
