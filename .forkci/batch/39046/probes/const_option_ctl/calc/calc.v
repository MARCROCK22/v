module calc

const inc = add_checked

fn add_checked(n int) ?int {
	if n < 0 {
		return none
	}
	return n + 1000
}

pub fn get(n int) int {
	if v := inc(n) {
		return v
	}
	return 5
}
