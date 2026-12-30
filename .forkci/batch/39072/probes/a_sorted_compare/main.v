type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.sorted_with_compare(fn (x &int, y &int) int {
		return *y - *x
	})[0] + 1)
}
