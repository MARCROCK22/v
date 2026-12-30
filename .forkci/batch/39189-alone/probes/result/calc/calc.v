module calc

pub const checked = check

fn check(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n + 1000
}
