module calc

fn maybe(n int) ?int {
	if n > 0 {
		return none
	}
	return n
}

pub fn get(n int) int {
	v := maybe(n) or {
		println('none')
		exit(0)
	}
	return v
}
