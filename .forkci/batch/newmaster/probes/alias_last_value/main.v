type Items = []int

fn main() {
	items := Items([1, 4])
	x := items.last()
	println(x)
	println(items.last() * 2)
	println(items.last() == 4)
}
