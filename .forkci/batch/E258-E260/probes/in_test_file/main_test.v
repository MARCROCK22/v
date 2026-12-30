fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const good = res(3)!
const fallback = opt(0) or { 7 }

fn test_values() {
	assert good == 3
	assert fallback == 7
}
