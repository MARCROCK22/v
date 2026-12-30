module calc

pub fn checked(n int) !int {
	return check(n)
}

fn check(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n + 1000
}
