module calc

const plus = checked

fn checked(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n + 1000
}

fn sum(n int) !int {
	return plus(n)! + 1
}

pub fn get() string {
	a := sum(1) or { -1 }
	b := sum(-5) or { -2 }
	if c := plus(3) {
		return '${a} ${b} ${c}'
	}
	return 'none'
}
