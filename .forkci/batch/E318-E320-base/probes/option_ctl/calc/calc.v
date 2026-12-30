module calc

const create = build

fn build(n int, k ?int) int {
	return n + k or { 0 }
}

pub fn get() int {
	return build(2, 5) + build(3)
}
