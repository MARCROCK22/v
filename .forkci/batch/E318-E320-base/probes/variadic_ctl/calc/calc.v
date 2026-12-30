module calc

const create = build

fn build(list ...int) int {
	mut sum := 500
	for n in list {
		sum += n
	}
	return sum
}

pub fn get() int {
	return build(1, 2) + build()
}
