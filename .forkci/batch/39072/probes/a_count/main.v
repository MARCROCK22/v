type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.count(it > 4) + 1)
	println(a.index(5) + 1)
	println(a.last_index(5) + 1)
}
