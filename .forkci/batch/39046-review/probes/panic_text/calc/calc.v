module calc

const panic = describe

fn describe(s string) int {
	return s.len
}

fn maybe(n int) ?int {
	if n > 0 {
		return none
	}
	return n
}

pub fn get() int {
	return maybe(1) or { panic('four') }
}
