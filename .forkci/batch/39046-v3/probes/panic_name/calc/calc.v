module calc

const panic = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

fn maybe(n int) ?int {
	if n > 0 {
		return none
	}
	return n
}

pub fn get() int {
	v := maybe(1) or { panic(1) }
	return v
}
