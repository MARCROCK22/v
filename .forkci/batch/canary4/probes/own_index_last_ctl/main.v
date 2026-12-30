type Items = []int

fn (items Items) at(i int) int {
	return items.last() + i
}

fn main() {
	println(Items([1, 4]).at(1))
}
