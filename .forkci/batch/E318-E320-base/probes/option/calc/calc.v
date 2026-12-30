module calc

const create = build

fn build(n int, k ?int) int {
	return n + k or { 0 }
}

pub fn get() int {
	return create(2, 5) + create(3)
}
