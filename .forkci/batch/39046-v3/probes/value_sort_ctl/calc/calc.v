module calc

const cmp = ascending

fn ascending(a &int, b &int) int {
	return *a - *b
}

pub fn get() []int {
	mut a := [3, 1, 2]
	a.sort_with_compare(cmp)
	return a
}
