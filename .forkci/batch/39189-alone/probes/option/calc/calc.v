module calc

pub const checked = check

fn check(n int) ?int {
	if n < 0 {
		return none
	}
	return n + 1000
}
