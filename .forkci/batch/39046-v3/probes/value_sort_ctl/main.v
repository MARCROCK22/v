import calc

fn own_cmp(a &int, b &int) int {
	return *b - *a
}

fn main() {
	println(calc.get())
	mut a := [3, 1, 2]
	a.sort_with_compare(own_cmp)
	println(a)
}
