type Items = []int

fn (items Items) [] (i int) int {
	return items.len + i
}

fn main() {
	items := Items([1, 4])
	println(items[1])
	println(items.last() + 1)
}
