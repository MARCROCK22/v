module m

pub struct Plus {
pub:
	call fn (int) int = fn (n int) int {
		return n + 1
	}
}

pub struct Times {
pub:
	call fn (int) int = fn (n int) int {
		return n * 100
	}
}
