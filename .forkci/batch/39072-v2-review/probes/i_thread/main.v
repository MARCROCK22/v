type Items = []int

fn add(a int) int {
	return a + 1
}

fn main() {
	items := Items([1, 2])
	h := spawn add(items.last() + 1)
	println(h.wait() + 1)
}
