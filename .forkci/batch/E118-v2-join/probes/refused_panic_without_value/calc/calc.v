module calc

const panic = show

fn show(v string) {
	println(v)
}

fn maybe(n int) ?int {
	if n > 0 {
		return none
	}
	return n
}

pub fn get() int {
	v := maybe(1) or { panic('text') }
	return v
}
