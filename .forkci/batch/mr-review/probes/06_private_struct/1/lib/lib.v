module lib

pub fn used() int {
	return 1
}

struct Hidden {
	n int
}

fn hidden() (Hidden, int) {
	return Hidden{1}, 2
}

pub fn uses_hidden() int {
	h, n := hidden()
	return h.n + n
}
