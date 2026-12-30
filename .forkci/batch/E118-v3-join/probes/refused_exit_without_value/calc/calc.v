module calc

const exit = show

fn show(v int) {
	println(v)
}

fn maybe(n int) ?int {
	if n > 0 {
		return none
	}
	return n
}

pub fn get() int {
	v := maybe(1) or { exit(1) }
	return v
}
