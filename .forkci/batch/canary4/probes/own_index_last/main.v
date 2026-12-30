type Items = []int

fn (items Items) [] (i int) int {
	return items.last() + i
}

fn main() {
	println(Items([1, 4])[1])
}
